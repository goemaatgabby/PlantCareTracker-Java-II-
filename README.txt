Plant Care Tracker - Java II Capability 1: Serve Dynamic Web Content

Environment: Apache NetBeans, Maven Web Application, JDK 17+, Apache Tomcat 10.1 (Jakarta Servlet 6).

DEMO:
1. Enter Monstera, 7, Bright indirect light, then click Show My Plant.
2. Verify the result page displays the three entered details.
3. Click Add Another Plant; enter Aloe Vera, 14, Direct sunlight; demonstrate changed output.

CURRENT SCOPE:
- Capability 1: working servlet receives data, adds request attributes, forwards to JSP, and JSP renders a custom result page.
- The form, basic validation, and responsive layout are starter features; full form validation, session management, persistent storage, etc. remain to be developed in subsequent capabilities.
- Data is NOT persisted between requests, and this does not yet constitute a multi-plant tracker.

Note: Servlet imports are jakarta.servlet.* for Tomcat 10.1. If you must use Tomcat 9, the project needs javax.servlet.* and a compatible servlet dependency instead.
