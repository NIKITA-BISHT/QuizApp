# QuizApp

A full-stack quiz platform for computer science topics, built as three Spring Boot microservices with a React + TypeScript frontend. Users register, take quizzes, review every answer with an explanation, and compete on a leaderboard. Admins manage the question bank.

## Features

- **Accounts and roles:** register and log in with email and password. Roles are `USER` and `ADMIN`. The app shell is public, but all quiz content requires an account.
- **Quizzes:** create a quiz by choosing a topic, a difficulty (Easy, Medium, Hard) and 5 to 10 questions. The questions are picked at random and fixed for that quiz.
- **Taking a quiz:** one question at a time, with a numbered navigator and a progress bar. Skipped questions count as wrong.
- **Result review:** score, percentage, and a per-question breakdown showing your answer, the correct answer and an explanation.
- **History and leaderboard:** every attempt is saved per user, and each quiz has a top-10 leaderboard.
- **Admin tools:** question bank with create, edit, delete, filters, keyword search and pagination; topic management; quiz deletion.
- **Seed data:** 10 computer science topics with 300 questions (10 per difficulty per topic), loaded through Flyway migrations.

## Architecture

```mermaid
flowchart LR
  Browser["React app :5173"] -->|"register, login"| US["User Service :8083"]
  Browser -->|"topics, question bank"| QS["Question Service :8081"]
  Browser -->|"quizzes, attempts"| QZ["Quiz Service :8082"]
  QZ -->|"OpenFeign + forwarded JWT"| QS
  US --> UDB[("user_db")]
  QS --> QDB[("question_db")]
  QZ --> ZDB[("quiz_db")]
```

| Service | Port | Database | Responsibility |
|---|---|---|---|
| user-service | 8083 | `user_db` | Registration, login, issues signed JWTs |
| question-service | 8081 | `question_db` | Topics, questions, random selection, answer evaluation |
| quiz-service | 8082 | `quiz_db` | Quizzes, attempts, history, leaderboard |

One PostgreSQL instance (in Docker) hosts the three separate databases.

### Key design decisions

- **Database per service.** Quiz Service stores question IDs and a snapshot of each answered question, so old results stay readable even if a question is edited or deleted later.
- **Answers never leave the server early.** Quiz takers receive questions without the correct option. Marking happens in Question Service, which owns the answers.
- **Stateless auth.** User Service signs a JWT (HS256). Every service validates it with the shared secret, and Quiz Service forwards the caller's token when it calls Question Service.
- **Resilient service calls.** Feign timeouts (2s connect, 5s read), and Question Service errors are mapped to clean responses: 404, 400, or 503 when the service is unavailable.
- **Versioned schema.** Flyway migrations create the tables and seed the data, and Hibernate runs in `validate` mode so the entities must match the schema.
- **Consistent errors.** Every service returns the same JSON error shape, with field-level details for validation failures.

## Tech stack

| Layer | Technology |
|---|---|
| Backend | Java, Spring Boot 4.2, Spring Web, Spring Data JPA, Spring Security (OAuth2 resource server, JWT), Spring Cloud OpenFeign, Bean Validation, Lombok |
| Database | PostgreSQL 16, Flyway |
| API docs | springdoc OpenAPI (Swagger UI) |
| Frontend | React, TypeScript, Vite, React Router, Axios, Bootstrap |
| Tooling | Docker Compose (database), Maven, ESLint |

## Project structure

```
quiz-app/
├── user-service/
├── question-service/
├── quiz-service/
├── frontend/
├── infra/              # database init script
├── docs/               # planning and requirements document
└── docker-compose.yml  # PostgreSQL
```

## Getting started

### Prerequisites

- JDK matching the `java.version` in the service `pom.xml` files
- Node.js 22 or newer
- Docker Desktop
- Git

### 1. Clone

```bash
git clone https://github.com/<your-username>/quiz-app.git
cd quiz-app
```

### 2. Configure secrets

Copy `.env.example` to `.env` in the repository root and fill it in:

```
DB_USERNAME=quizApp
DB_PASSWORD=choose_a_password
JWT_SECRET=<random string, at least 32 characters>
ADMIN_NAME=Admin
ADMIN_EMAIL=admin@quizapp.com
ADMIN_PASSWORD=choose_an_admin_password
```

Generate a JWT secret:

```powershell
# Windows PowerShell
$b = New-Object byte[] 48; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); [Convert]::ToBase64String($b)
```

```bash
# macOS / Linux
openssl rand -base64 48
```

The `.env` file is git-ignored. All three services read it from the repository root.

### 3. Start PostgreSQL

```bash
docker compose up -d
```

This creates `question_db`, `quiz_db` and `user_db` on first start.

### 4. Start the backend services

Run each one from **inside its own folder**, in three terminals, because they read `../.env`:

```bash
cd user-service && ./mvnw spring-boot:run
cd question-service && ./mvnw spring-boot:run
cd quiz-service && ./mvnw spring-boot:run
```

On first start, Flyway creates the tables and loads the 300 seed questions, and User Service creates the admin account from your `.env`.

### 5. Start the frontend

The frontend reads the service URLs from `frontend/.env.development`:

```
VITE_AUTH_URL=http://localhost:8083
VITE_QUESTION_URL=http://localhost:8081
VITE_QUIZ_URL=http://localhost:8082
```

```bash
cd frontend
npm install
npm run dev
```

Open http://localhost:5173. Register a new account, or log in with the admin credentials from `.env` to see the admin pages.

### API documentation

Each service exposes Swagger UI. Use the **Authorize** button and paste a token from `POST /api/auth/login`.

- http://localhost:8083/swagger-ui/index.html (User Service)
- http://localhost:8081/swagger-ui/index.html (Question Service)
- http://localhost:8082/swagger-ui/index.html (Quiz Service)

## API overview

### User Service

| Method | Path | Access |
|---|---|---|
| POST | `/api/auth/register` | Public |
| POST | `/api/auth/login` | Public |
| GET | `/api/auth/me` | Logged in |

### Question Service

| Method | Path | Access |
|---|---|---|
| GET | `/api/topics`, `/api/topics/{id}` | Logged in |
| POST | `/api/topics` | Admin |
| GET, POST | `/api/questions` | Admin |
| GET, PUT, DELETE | `/api/questions/{id}` | Admin |
| GET | `/api/questions/random-ids` | Logged in |
| POST | `/api/questions/by-ids` | Logged in |
| POST | `/api/questions/evaluate` | Logged in |

`GET /api/questions` supports `topicId`, `difficulty`, `keyword`, `page` and `size`.

### Quiz Service

| Method | Path | Access |
|---|---|---|
| POST | `/api/quizzes` | Logged in |
| GET | `/api/quizzes` | Logged in (optional `topicId`) |
| GET | `/api/quizzes/{id}` | Logged in |
| GET | `/api/quizzes/{id}/questions` | Logged in |
| POST | `/api/quizzes/{id}/submit` | Logged in |
| GET | `/api/quizzes/{id}/leaderboard` | Logged in |
| GET | `/api/quizzes/{id}/attempts` | Admin |
| DELETE | `/api/quizzes/{id}` | Admin |
| GET | `/api/attempts/me` | Logged in |
| GET | `/api/attempts/{id}` | Owner or admin |

## Known limitations and roadmap

- Quizzes are capped at 10 questions, because each topic has 10 questions per difficulty.
- The leaderboard lists attempts, so a user who retakes a quiz can appear more than once. Showing each user's best attempt is planned.
- Any logged-in user can call the `evaluate` endpoint directly. Dedicated service-to-service credentials would close this.
- Planned: unit and integration tests, refresh tokens, an API gateway, timed quizzes, and a CI pipeline.

## Author

Built by Nikita.
 