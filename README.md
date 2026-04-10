# crud-api
(MVC) CRUD API Assignment for CSC-340

A RESTful API for managing a character database, built with Spring Boot, Spring Data JPA, and PostgreSQL. This project was built for CSC-340.

Now includes MVC functionality!

## Table of Contents
- [What is This Project?](#what-is-this-project)
- [Demo Video](#demo-video)
- [MVC Demo Video](#mvc-demo-video)
- [Technology Stack](#technology-stack)
- [Installation & Setup](#installation--setup)
- [API Endpoints](#api-endpoints)

## What is This Project?
This is a CRUD API (Create, Read, Update, Delete) that manages character records. It demonstrates how to:
- Build a REST API with Spring Boot
- Connect to a PostgreSQL database using JPA
- Structure a layered Spring Boot application (Controller, Service, Repository)
- Perform database operations using custom queries

## Demo Video
**[[Demo video link](https://uncg-my.sharepoint.com/:v:/g/personal/jxpickett_uncg_edu/IQBScWi_FEBHQYQBa8sT6T3yAQjzGG-XQ5h-k1hGa6A3_PI?nav=eyJyZWZlcnJhbEluZm8iOnsicmVmZXJyYWxBcHAiOiJPbmVEcml2ZUZvckJ1c2luZXNzIiwicmVmZXJyYWxBcHBQbGF0Zm9ybSI6IldlYiIsInJlZmVycmFsTW9kZSI6InZpZXciLCJyZWZlcnJhbFZpZXciOiJNeUZpbGVzTGlua0NvcHkifX0&e=TISJDx)]**

## MVC Demo Video
**[[Demo video link](https://uncg-my.sharepoint.com/:v:/g/personal/jxpickett_uncg_edu/IQD-jvwcMR1cSoswBPXm4xBeAW-f0LHppOJYFSaCa7SY5p4?e=0SGLe9)]**

## Technology Stack
| Technology | Purpose |
| :--- | :--- |
| **Java** | Programming language |
| **Spring Boot** | Framework for building the application |
| **Spring Data JPA** | ORM layer for database access |
| **PostgreSQL** | Relational database (Neon.tech) |
| **Maven** | Build and dependency management |

## Installation & Setup

### Prerequisites
1. **Java JDK** installed on your machine.
2. A **Neon.tech PostgreSQL** database. 

### Setup Instructions
1. **Clone the Project**
   ```bash
   git clone <your-repository-url>
   cd <your-repository-name>
   ```

2. **Database Configuration**
   - Get your PostgreSQL connection string from Neon.tech.
   - Stop tracking your local `application.properties` to keep your credentials safe:
     ```bash
     git update-index --skip-worktree src/main/resources/application.properties
     ```
   - Update `src/main/resources/application.properties` with your connection details:
     ```properties
     spring.datasource.url=jdbc:postgresql://<your-host>:5432/<your-db>
     spring.datasource.username=<your-username>
     spring.datasource.password=<your-password>
     spring.jpa.hibernate.ddl-auto=update
     ```

3. **Run the Application**
   Using the Maven wrapper in your terminal:
   ```bash
   ./mvnw spring-boot:run
   ```
   *(Use `mvnw.cmd spring-boot:run` on Windows).* The application will start on `http://localhost:8080`.

---

## API Endpoints

All endpoints use the base URL: `http://localhost:8080/characters`

### 1. Get All Characters
`GET /characters`
**Description:** Retrieve a list of all characters in the database.

**Example Request:**
```bash
curl http://localhost:8080/characters
```

### 2. Get Character by ID
`GET /characters/{id}`
**Description:** Retrieve a single character by their auto-generated ID.

**Example Request:**
```bash
curl http://localhost:8080/characters/1
```

### 3. Create a New Character
`POST /characters`
**Description:** Create a new character record in the database.

**Example Request:**
```bash
curl -X POST http://localhost:8080/characters \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Kuromi",
    "description": "A rebellious character with a criminal streak and a hidden girly side.",
    "universe": "My Melody",
    "species": "Rabbit"
  }'
```

### 4. Get Characters by Category (Universe)
`GET /characters/category/{category}`
**Description:** Retrieve all characters that belong to a specific universe.

**Example Request:**
```bash
curl http://localhost:8080/characters/category/Hapidanbui
```

### 5. Search Characters by Name
`GET /characters/search?name={substring}`
**Description:** Search for characters using a partial or full name match.

**Example Request:**
```bash
curl "http://localhost:8080/characters/search?name=ker"
```

### 6. Update a Character
`PUT /characters/{id}`
**Description:** Update an existing character's information.

**Example Request:**
```bash
curl -X PUT http://localhost:8080/characters/1 \
  -H "Content-Type: application/json" \
  -d '{
    "name": "Kuromi",
    "description": "A rebellious character with a criminal streak and a hidden girly side. The dark counterpart to My Melody.",
    "universe": "My Melody",
    "species": "Rabbit"
  }'
```

### 7. Delete a Character
`DELETE /characters/{id}`
**Description:** Delete an existing character record from the database.

**Example Request:**
```bash
curl -X DELETE http://localhost:8080/characters/1
```