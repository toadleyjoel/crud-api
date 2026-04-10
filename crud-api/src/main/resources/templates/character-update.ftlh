<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>${title}</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">
    <h1>${title}</h1>
    <form action="/characters/update" method="post" class="mt-3">
        <input type="hidden" name="characterId" value="${character.characterId}">

        <div class="mb-3">
            <label class="form-label">Name:</label>
            <input type="text" name="name" value="${character.name}" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Universe:</label>
            <input type="text" name="universe" value="${character.universe}" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Species:</label>
            <input type="text" name="species" value="${character.species}" class="form-control" required>
        </div>
        <div class="mb-3">
            <label class="form-label">Description:</label>
            <textarea name="description" class="form-control" required>${character.description}</textarea>
        </div>
        <button type="submit" class="btn btn-primary">Update Character</button>
        <a href="/characters/${character.characterId}" class="btn btn-secondary">Cancel</a>
    </form>
</body>
</html>