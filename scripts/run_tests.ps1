param(
    [string]$ProjectPath = "$PSScriptRoot\..",
    [string]$ReportFile = "$PSScriptRoot\..\test-report.md"
)

# Ensure we are on Windows PowerShell and have Maven
Write-Host 'Starting test run and report generation...'
if (-not (Get-Command mvn -ErrorAction SilentlyContinue)) {
    Write-Error "Apache Maven (mvn) is not available in PATH. Install Maven and retry." 
    exit 1
}

# Move to project path
Push-Location $ProjectPath
try {
    $start = Get-Date
    Write-Host 'Cleaning and running tests via Maven...'
    $mvnOutput = & mvn -q clean test 2>&1
    $exitCode = $LASTEXITCODE
    $end = Get-Date

    # Discover surefire reports
    $reportsDir = Join-Path $ProjectPath 'target\surefire-reports'
    $existsReports = Test-Path $reportsDir
    $summary = @()
    $details = @()
    $totalTests = 0
    $totalFailures = 0
    $totalErrors = 0
    $totalSkipped = 0

    if ($existsReports) {
        $xmlFiles = Get-ChildItem -Path $reportsDir -Filter "TEST-*.xml" -ErrorAction SilentlyContinue
        foreach ($xml in $xmlFiles) {
            try {
                [xml]$x = Get-Content -LiteralPath $xml.FullName
                $tests = [int]$x.testsuite.tests
                $failures = [int]$x.testsuite.failures
                $errors = [int]$x.testsuite.errors
                $skipped = [int]$x.testsuite.skipped
                $name = $x.testsuite.name
                $time = [string]$x.testsuite.time

                $totalTests += $tests
                $totalFailures += $failures
                $totalErrors += $errors
                $totalSkipped += $skipped

                $details += ('- {0}: {1} tests, {2} failures, {3} errors, {4} skipped (time: {5} s)' -f $name, $tests, $failures, $errors, $skipped, $time)
            } catch {
                $details += "- $(Split-Path $xml.FullName -Leaf): Unable to parse XML"
            }
        }
    }

    $duration = New-TimeSpan -Start $start -End $end
    $status = if ($exitCode -eq 0) { "success" } else { "failure" }

    # Build Markdown report
    $md = @()
    $md += '**Test Summary**'
    $md += ('- **Status:** {0}' -f $status)
    $md += ('- **Started:** {0}' -f $start.ToString('yyyy-MM-dd HH:mm:ss'))
    $md += ('- **Ended:** {0}' -f $end.ToString('yyyy-MM-dd HH:mm:ss'))
    $md += ('- **Duration:** {0} seconds' -f [math]::Round($duration.TotalSeconds,2))
    $md += ('- **Total Tests:** {0}' -f $totalTests)
    $md += ('- **Failures:** {0}' -f $totalFailures)
    $md += ('- **Errors:** {0}' -f $totalErrors)
    $md += ('- **Skipped:** {0}' -f $totalSkipped)
    if (-not $existsReports) {
        $md += '- **Note:** No surefire reports found at target/surefire-reports.'
    }
    $md += ''
    $md += '**Per-Suite Details**'
    if ($details.Count -gt 0) {
        $md += $details
    } else {
        $md += '- No test suites detected.'
    }
    $md += ''
    $md += '**Maven Output (tail)**'
    $md += '- View full logs by running `mvn clean test`'
    $tail = $mvnOutput | Select-Object -Last 50
    foreach ($line in $tail) { $md += ($line.ToString()) }

    # Write report
    $nl = [Environment]::NewLine
    $mdContent = ($md -join $nl) + $nl
    Set-Content -LiteralPath $ReportFile -Value $mdContent -Encoding UTF8
    Write-Host ('Test report written to: {0}' -f $ReportFile)

    # Exit with Maven's exit code
    exit $exitCode
}
finally {
    Pop-Location
}
