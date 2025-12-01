**Test Summary**
- **Status:** success
- **Started:** 2025-12-01 21:05:30
- **Ended:** 2025-12-01 21:05:52
- **Duration:** 21,84 seconds
- **Total Tests:** 14
- **Failures:** 0
- **Errors:** 0
- **Skipped:** 0

**Per-Suite Details**
- com.renault.garage.domain.model.GarageVehicleQuotaTest: 4 tests, 0 failures, 0 errors, 0 skipped (time: 0.364 s)
- com.renault.garage.domain.service.impl.GarageServiceImplTest: 6 tests, 0 failures, 0 errors, 0 skipped (time: 2.367 s)
- com.renault.garage.presentation.controller.GarageControllerIntegrationTest: 4 tests, 0 failures, 0 errors, 0 skipped (time: 6.221 s)

**Maven Output (tail)**
- View full logs by running `mvn clean test`
Java HotSpot(TM) 64-Bit Server VM warning: Sharing is only supported for boot loader classes because bootstrap classpath has been appended
21:05:45.343 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Deleting garage with ID: 999
21:05:45.416 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Deleting garage with ID: 1
21:05:45.417 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Garage deleted successfully: 1
21:05:45.429 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Creating new garage: Garage Renault Paris
21:05:45.440 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Creating new garage: Garage Renault Paris
21:05:45.441 [main] INFO com.renault.garage.domain.service.impl.GarageServiceImpl -- Garage created successfully with ID: 1
21:05:45.800 [main] INFO org.springframework.test.context.support.AnnotationConfigContextLoaderUtils -- Could not detect default configuration classes for test class [com.renault.garage.presentation.controller.GarageControllerIntegrationTest]: GarageControllerIntegrationTest does not declare any static, non-private, non-final, nested classes annotated with @Configuration.
21:05:46.184 [main] INFO org.springframework.boot.test.context.SpringBootTestContextBootstrapper -- Found @SpringBootConfiguration com.renault.garage.GarageManagementApplication for test class com.renault.garage.presentation.controller.GarageControllerIntegrationTest

  .   ____          _            __ _ _
 /\\ / ___'_ __ _ _(_)_ __  __ _ \ \ \ \
( ( )\___ | '_ | '_| | '_ \/ _` | \ \ \ \
 \\/  ___)| |_)| | | | | || (_| |  ) ) ) )
  '  |____| .__|_| |_|_| |_\__, | / / / /
 =========|_|==============|___/=/_/_/_/
 :: Spring Boot ::                (v3.2.0)

2025-12-01T21:05:47.500+01:00  INFO 15280 --- [renault-garage-management] [           main] .r.g.p.c.GarageControllerIntegrationTest : Starting GarageControllerIntegrationTest using Java 17.0.9 with PID 15280 (started by moham in C:\Users\moham\Downloads\yasserharbili\Gestiongarrage)
2025-12-01T21:05:47.501+01:00 DEBUG 15280 --- [renault-garage-management] [           main] .r.g.p.c.GarageControllerIntegrationTest : Running with Spring Boot v3.2.0, Spring v6.1.1
2025-12-01T21:05:47.503+01:00  INFO 15280 --- [renault-garage-management] [           main] .r.g.p.c.GarageControllerIntegrationTest : No active profile set, falling back to 1 default profile: "default"
2025-12-01T21:05:47.548+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.c.s.GenericWebApplicationContext   : Refreshing org.springframework.web.context.support.GenericWebApplicationContext@3987a1e8
2025-12-01T21:05:50.377+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerMapping : 12 mappings in 'requestMappingHandlerMapping'
2025-12-01T21:05:50.566+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.handler.SimpleUrlHandlerMapping  : Patterns [/webjars/**, /**] in 'resourceHandlerMapping'
2025-12-01T21:05:50.632+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerAdapter : ControllerAdvice beans: 0 @ModelAttribute, 0 @InitBinder, 1 RequestBodyAdvice, 1 ResponseBodyAdvice
2025-12-01T21:05:50.704+01:00 DEBUG 15280 --- [renault-garage-management] [           main] .m.m.a.ExceptionHandlerExceptionResolver : ControllerAdvice beans: 1 @ExceptionHandler, 1 ResponseBodyAdvice
2025-12-01T21:05:50.791+01:00  WARN 15280 --- [renault-garage-management] [           main] .s.s.UserDetailsServiceAutoConfiguration : 

Using generated security password: aaffca55-3bae-483f-a228-ddaa95a340f8

This generated password is for development use only. Your security configuration must be updated before running your application in production.

2025-12-01T21:05:51.070+01:00  INFO 15280 --- [renault-garage-management] [           main] o.s.s.web.DefaultSecurityFilterChain     : Will secure any request with [org.springframework.security.web.session.DisableEncodeUrlFilter@636787fd, org.springframework.security.web.context.request.async.WebAsyncManagerIntegrationFilter@3e7e4aea, org.springframework.security.web.context.SecurityContextHolderFilter@7669fc90, org.springframework.security.web.header.HeaderWriterFilter@17ed6578, org.springframework.web.filter.CorsFilter@78835956, org.springframework.security.web.csrf.CsrfFilter@3387d45e, org.springframework.security.web.authentication.logout.LogoutFilter@3a6732bc, org.springframework.security.web.authentication.UsernamePasswordAuthenticationFilter@64a2966a, org.springframework.security.web.authentication.ui.DefaultLoginPageGeneratingFilter@60319a00, org.springframework.security.web.authentication.ui.DefaultLogoutPageGeneratingFilter@38794a3, org.springframework.security.web.authentication.www.BasicAuthenticationFilter@6845dfcc, org.springframework.security.web.savedrequest.RequestCacheAwareFilter@21b4a7d, org.springframework.security.web.servletapi.SecurityContextHolderAwareRequestFilter@5e744b4b, org.springframework.security.web.authentication.AnonymousAuthenticationFilter@5c00b341, org.springframework.security.web.access.ExceptionTranslationFilter@8dbe78f, org.springframework.security.web.access.intercept.AuthorizationFilter@5b3c2e59]
2025-12-01T21:05:51.146+01:00  INFO 15280 --- [renault-garage-management] [           main] o.s.b.t.m.w.SpringBootMockServletContext : Initializing Spring TestDispatcherServlet ''
2025-12-01T21:05:51.146+01:00  INFO 15280 --- [renault-garage-management] [           main] o.s.t.web.servlet.TestDispatcherServlet  : Initializing Servlet ''
2025-12-01T21:05:51.148+01:00  INFO 15280 --- [renault-garage-management] [           main] o.s.t.web.servlet.TestDispatcherServlet  : Completed initialization in 2 ms
2025-12-01T21:05:51.186+01:00  INFO 15280 --- [renault-garage-management] [           main] .r.g.p.c.GarageControllerIntegrationTest : Started GarageControllerIntegrationTest in 4.846 seconds (process running for 9.779)
2025-12-01T21:05:51.340+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerMapping : Mapped to com.renault.garage.presentation.controller.GarageController#createGarage(GarageRequest)
2025-12-01T21:05:51.423+01:00 DEBUG 15280 --- [renault-garage-management] [           main] m.m.a.RequestResponseBodyMethodProcessor : Read "application/json" to [GarageRequest(name=Garage Renault Paris, address=123 Rue de la RÚpublique, 75001 Paris, telephone=+3 (truncated)...]
2025-12-01T21:05:51.579+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Using 'application/json', given [*/*] and supported [application/json, application/*+json]
2025-12-01T21:05:51.597+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Writing [GarageResponse(id=1, name=Garage Renault Paris, address=123 Rue de la RÚpublique, 75001 Paris, telep (truncated)...]
2025-12-01T21:05:51.690+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerMapping : Mapped to com.renault.garage.presentation.controller.GarageController#getAllGarages(Pageable)
2025-12-01T21:05:51.707+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Using 'application/json', given [*/*] and supported [application/json, application/*+json]
2025-12-01T21:05:51.708+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Writing [Page 1 of 1 containing com.renault.garage.application.dto.response.GarageResponse instances]
2025-12-01T21:05:51.743+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerMapping : Mapped to com.renault.garage.presentation.controller.GarageController#getGarageById(Long)
2025-12-01T21:05:51.746+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Using 'application/json', given [*/*] and supported [application/json, application/*+json]
2025-12-01T21:05:51.747+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Writing [GarageResponse(id=1, name=Garage Renault Paris, address=123 Rue de la RÚpublique, 75001 Paris, telep (truncated)...]
2025-12-01T21:05:51.757+01:00 DEBUG 15280 --- [renault-garage-management] [           main] s.w.s.m.m.a.RequestMappingHandlerMapping : Mapped to com.renault.garage.presentation.controller.GarageController#deleteGarage(Long)
2025-12-01T21:05:51.759+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Using 'application/json', given [*/*] and supported [application/json, application/*+json]
2025-12-01T21:05:51.760+01:00 DEBUG 15280 --- [renault-garage-management] [           main] o.s.w.s.m.m.a.HttpEntityMethodProcessor  : Nothing to write: null body

