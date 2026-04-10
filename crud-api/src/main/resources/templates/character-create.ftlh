<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create New Character</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">
    <h1>Create New Character</h1>
    <form action="/characters/create" method="post" class="mt-3">
        <div class="mb-3">
            <label class="form-label">Name:</label>
            <input type="text" name="name" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Universe:</label>
            <input type="text" name="universe" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Species:</label>
            <input type="text" name="species" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Description:</label>
            <textarea name="description" class="form-control" required></textarea>
        </div>
        <button type="submit" class="btn btn-success">Save Character</button>
        <a href="/characters/all" class="btn btn-secondary">Cancel</a>
    </form>
</body>
</html>