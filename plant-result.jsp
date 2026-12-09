<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Your Plant - Plant Care Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/css/styles.css" rel="stylesheet">
</head>
<body>
<main class="container py-5" style="max-width:720px">
    <h1>🌱 Your Plant Care Summary</h1>
    <div class="card p-4 my-4 shadow-sm">
        <h2>${plantName}</h2>
        <p><strong>Watering schedule:</strong> Every ${wateringDays} day(s)</p>
        <p><strong>Sunlight:</strong> ${sunlight}</p>
        <p class="text-muted mb-0">Tip: Check the soil before watering; your plant's needs may vary.</p>
    </div>
    <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-success">Add Another Plant</a>
</main>
</body>
</html>
