<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Character Details</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">
    <#if character??>
        <h1>${character.name}</h1>
        <p><strong>Universe:</strong> ${character.universe}</p>
        <p><strong>Species:</strong> ${character.species}</p>
        <p><strong>Description:</strong> ${character.description}</p>

        <a href="/characters/updateForm/${character.characterId}" class="btn btn-warning mt-3">Edit Character</a>
        <a href="/characters/all" class="btn btn-secondary mt-3">Back to Gallery</a>
    <#else>
        <h1>Character not found.</h1>
        <a href="/characters/all" class="btn btn-secondary mt-3">Back to Gallery</a>
    </#if>
</body>
</html>