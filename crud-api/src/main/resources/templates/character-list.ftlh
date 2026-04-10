<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Character Gallery</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="container mt-4">
    <h1>Character Gallery</h1>
    <a href="/characters/create" class="btn btn-primary mb-3">Create New Character</a>
    <a href="/characters/about" class="btn btn-secondary mb-3">About</a>

    <div class="row">
        <#list characterList as character>
        <div class="col-md-4 mb-3">
            <div class="card">
                <div class="card-body">
                    <h5 class="card-title">${character.name}</h5>
                    <h6 class="card-subtitle mb-2 text-muted">${character.universe} - ${character.species}</h6>
                    <p class="card-text">${character.description}</p>
                    <a href="/characters/${character.characterId}" class="card-link btn btn-sm btn-info">View Details</a>
                    <a href="/characters/delete/${character.characterId}" class="card-link btn btn-sm btn-danger">Delete</a>
                </div>
            </div>
        </div>
        </#list>
    </div>
</body>
</html>