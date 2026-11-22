# Cosmic Learning

An interactive space-education web app featuring 3D planet simulations, space news, AI chat, and user profiles.

**Stack:** Flutter Web · Spring Boot 3 · MySQL 8 · Docker

---

## Quick Start (Docker)

The easiest way to run everything — database, backend, and frontend — in one command.

### Prerequisites

- [Docker Desktop](https://www.docker.com/products/docker-desktop/) installed and running
- [Git LFS](https://git-lfs.com/) installed (required to pull the 3D model files)

### Steps

```bash
# 1. Clone the repo (LFS downloads the 3D models automatically)
git clone https://github.com/usmanTheCoder/cosmic-learning.git
cd cosmic-learning

# 2. (Optional) edit credentials in .env before first run
#    The defaults work out of the box for local development

# 3. Build and start all services
docker compose up --build
```

| Service  | URL                     |
|----------|-------------------------|
| Frontend | http://localhost        |
| Backend  | http://localhost:8080   |
| Database | internal (port 3306)    |

> The first build takes several minutes — Flutter downloads its SDK and compiles the app, Maven downloads dependencies, and the 3D model files are copied into the nginx image. Subsequent builds are cached.

### Stopping

```bash
docker compose down          # stop containers, keep database volume
docker compose down -v       # stop containers AND delete database
```

---

## Manual Setup (Development)

Use this if you want hot-reload on the Flutter side while developing.

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (stable channel)
- [Java 17](https://adoptium.net/)
- [Maven 3.9+](https://maven.apache.org/download.cgi)
- [MySQL 8](https://dev.mysql.com/downloads/mysql/) running locally

### 1 — Database

Create the database in MySQL (Spring Boot creates the tables automatically on first run via `ddl-auto=update`):

```sql
CREATE DATABASE CosmicLearningDB;
```

### 2 — Backend

```bash
cd CosmicLearningBE
mvn spring-boot:run
```

Runs on **http://localhost:8080**

> If your MySQL credentials differ from the defaults, edit `src/main/resources/application.properties` or set the environment variables listed in the [Environment Variables](#environment-variables) section.

### 3 — Frontend

```bash
cd CosmicLearningFE
flutter pub get
flutter run -d web-server --web-port 3000
```

Runs on **http://localhost:3000**

> Hot reload (`r` in the terminal) works for most changes. If the DWDS connection drops, kill the process and re-run.

---

## Environment Variables

All Docker configuration lives in `.env` at the project root. The file is committed with working defaults for local development — change values before deploying to a server.

| Variable        | Default            | Description                        |
|-----------------|--------------------|------------------------------------|
| `DB_NAME`       | `CosmicLearningDB` | MySQL database name                |
| `DB_USER`       | `root`             | MySQL username                     |
| `DB_PASSWORD`   | `Salman123Sharif`  | MySQL password                     |
| `BACKEND_PORT`  | `8080`             | Host port mapped to the backend    |
| `FRONTEND_PORT` | `80`               | Host port mapped to the frontend   |

---

## Project Structure

```
cosmic-learning/
├── docker-compose.yml          # Orchestrates db + backend + frontend
├── .env                        # Local environment variables
├── .env.example                # Template — copy to .env if needed
│
├── CosmicLearningBE/           # Spring Boot backend
│   ├── Dockerfile
│   └── src/main/java/.../
│       ├── controller/         # REST endpoints
│       ├── service/            # Business logic
│       ├── repository/         # JPA repositories
│       └── model/              # JPA entities
│
└── CosmicLearningFE/           # Flutter web frontend
    ├── Dockerfile
    ├── nginx.conf
    ├── lib/
    │   ├── main.dart
    │   └── features/
    │       ├── Authentication/     # Sign in / Sign up
    │       ├── Presentation/
    │       │   ├── Screens/        # All UI pages
    │       │   └── Providers/      # Riverpod state
    │       └── data/               # Services, repos, models
    ├── web/
    │   ├── planet_viewer.html      # 3D model viewer (model-viewer + star field)
    │   └── models/                 # GLB 3D assets (stored in Git LFS)
    └── assets/
        └── images/                 # Planet thumbnails and UI images
```

---

## API Reference

Base URL: `http://localhost:8080`

### Auth
| Method | Endpoint                   | Description              |
|--------|----------------------------|--------------------------|
| POST   | `/UserAuthentication`      | Sign in, returns user ID |
| POST   | `/addUser`                 | Register new user        |
| GET    | `/{id}`                    | Get user by ID           |
| PUT    | `/updatePassword/{id}`     | Change password          |
| DELETE | `/delete/{id}`             | Delete account           |

### Profile
| Method | Endpoint                        | Description              |
|--------|---------------------------------|--------------------------|
| GET    | `/profile/{userId}`             | Get profile              |
| PUT    | `/profile/update/{id}`          | Update avatar (multipart)|
| PUT    | `/profile/updateData/{id}`      | Update name / bio        |
| GET    | `/profile/image/{id}`           | Get profile image        |

### Planets & Favourites
| Method | Endpoint                             | Description               |
|--------|--------------------------------------|---------------------------|
| GET    | `/api/planets/getPlanets/api`        | List all planets          |
| POST   | `/api/favorites/{userId}`            | Add planet to favourites  |
| GET    | `/favorites/get/{userId}`            | Get user's favourites     |
| DELETE | `/deleteFavorites/{planetName}/{id}` | Remove favourite          |

### Bookmarks
| Method | Endpoint                              | Description               |
|--------|---------------------------------------|---------------------------|
| POST   | `/bookmarks/add/{userId}`             | Bookmark an article       |
| GET    | `/fetchBookmarks/{userId}`            | Get user's bookmarks      |
| DELETE | `/deleteBookmark/{articleId}/{userId}`| Remove bookmark           |

---

## Test Account

A test account is available for local development:

| Field    | Value             |
|----------|-------------------|
| Email    | `test@cosmic.com` |
| Password | `Test1234`        |

---

## Notes

- **3D Models** are tracked with [Git LFS](https://git-lfs.com/). Run `git lfs pull` after cloning if models are missing.
- **Firebase** is wired up for AI chat history but requires a `firebase_options.dart` config file to activate. Without it, chat history is silently skipped.
- **News** is sourced live from the [Spaceflight News API](https://api.spaceflightnewsapi.net/v4/articles/).
