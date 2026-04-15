# Documentation Ticketo

## Descriptif du projet

Ticketo est une application de gestion de tickets composee de deux parties:

- Un backend en Python avec uv, FastAPI et SQLModel.
- Un frontend en Vue 3 (Vite) qui consomme l'API du backend.

Le backend expose une API REST pour creer, lister, modifier et supprimer des tickets.
Le frontend propose une interface simple pour manipuler ces tickets.

## Architecture

- backend: API FastAPI, modeles SQLModel, base SQLite locale.
- frontend: application Vue 3 avec routage et appels API via fetch.

## Prerequis

- Python 3.13+
- Node.js 24+
- npm 11+
- uv (installe avec `pip install uv` si necessaire)

## Demarrer le projet

### 1) Demarrer le backend

Depuis la racine du projet:

```bash
cd backend
uv run uvicorn main:app --reload
```

API disponible sur:

- http://localhost:8000
- Documentation Swagger: http://localhost:8000/docs

### 2) Demarrer le frontend

Dans un second terminal, depuis la racine du projet:

```bash
cd frontend
npm run dev
```

Application disponible sur:

- http://localhost:5173

## Configuration frontend

Le frontend lit l'URL de l'API depuis `frontend/.env`:

```env
VITE_API_URL=http://localhost:8000/api
```

## Endpoints API principaux

- GET /api/tickets/
- GET /api/tickets/{ticket_id}
- POST /api/tickets/
- PATCH /api/tickets/{ticket_id}
- DELETE /api/tickets/{ticket_id}
