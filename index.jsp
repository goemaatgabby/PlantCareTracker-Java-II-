<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Plant Care Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<main class="container py-5" style="max-width:720px">
    <h1 class="mb-2">🌿 Plant Care Tracker</h1>
    <p class="text-muted">Enter a plant to see its personalized care summary.</p>
    <% if (request.getAttribute("error") != null) { %>
       <div class="alert alert-danger" role="alert">Please check your entries and try again.</div>
    <% } %>
    <form action="${pageContext.request.contextPath}/plant" method="post" class="card p-4 shadow-sm">
        <div class="mb-3">
            <label for="plantName" class="form-label">Plant name</label>
            <input id="plantName" name="plantName" class="form-control" type="text" maxlength="50" required placeholder="e.g., Monstera">
        </div>
        <div class="mb-3">
            <label for="wateringDays" class="form-label">Water every how many days?</label>
            <input id="wateringDays" name="wateringDays" class="form-control" type="number" min="1" max="30" required placeholder="e.g., 7">
        </div>
        <div class="mb-3">
            <label for="sunlight" class="form-label">Light preference</label>
            <select id="sunlight" name="sunlight" class="form-select" required>
                <option value="">Select one</option>
                <option>Direct sunlight</option>
                <option>Bright indirect light</option>
                <option>Low light</option>
            </select>
        </div>
        <button type="submit" class="btn btn-success">Save My Plant</button>
    </form>
    <div class="mt-3">
        <a href="${pageContext.request.contextPath}/plant" class="btn btn-outline-success">View Saved Plants</a>
        <p class="small text-muted mt-2">Save more than one plant and view them together. These plants are remembered during the current browser session, not permanently in a database.</p>
    </div>
</main>
</body>
</html>
