<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List,com.planttracker.Plant" %>
<%!
    // Escape dynamic text before inserting it into HTML.
    private String html(String s) {
        if (s == null) return "";
        return s.replace("&", "&amp;").replace("<", "&lt;")
                .replace(">", "&gt;").replace("\"", "&quot;")
                .replace("'", "&#39;");
    }
%>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Saved Plants - Plant Care Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<main class="container py-5" style="max-width:720px">
    <h1>🌱 Your Saved Plants</h1>
    <p class="text-muted">Your plants are stored for the current HTTP session, not in a permanent database.</p>
    <%
       List<Plant> plants = (List<Plant>) request.getAttribute("plants");
       if (plants == null || plants.isEmpty()) {
    %>
        <div class="alert alert-info">No saved plants yet. Add one using the form.</div>
    <% } else {
           for (Plant plant : plants) {
    %>
        <div class="card p-4 my-3 shadow-sm">
            <h2><%= html(plant.getName()) %></h2>
            <p><strong>Watering schedule:</strong> Every <%= plant.getWateringDays() %> day(s)</p>
            <p><strong>Sunlight:</strong> <%= html(plant.getSunlight()) %></p>
            <p class="text-muted mb-0">Tip: Check the soil before watering.</p>
        </div>
    <%     }
       }
    %>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-success">Add Another Plant</a>
    <a href="${pageContext.request.contextPath}/plant" class="btn btn-outline-success">Refresh Saved Plants</a>
    <form action="${pageContext.request.contextPath}/plant" method="post" class="mt-3">
        <input type="hidden" name="action" value="clear">
        <button type="submit" class="btn btn-danger">Clear All Plants / End Session</button>
    </form>
</main>
</body>
</html>
