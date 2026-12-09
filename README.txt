Plant Care Tracker — Capability 2: Session Management (Multiple Plants)

Open the PlantCareTracker Maven project in NetBeans using Tomcat 10.1 and Java 17+.
Run the application, add Monstera, choose watering days and sunlight, then Save.
Click Add Another Plant and save Pothos. Both plants appear in Your Saved Plants.
You can navigate back to the form and revisit View Saved Plants; data persists across HTTP requests within the same session.
Use Clear All Plants / End Session to remove all entries and invalidate the session.

This uses HttpSession only, not MySQL/database storage. Session data may be lost if Tomcat restarts or the session expires.

Changed files:
 src/main/java/com/planttracker/Plant.java (new)
 src/main/java/com/planttracker/PlantServlet.java
 src/main/webapp/WEB-INF/views/plant-result.jsp
 src/main/webapp/index.jsp
