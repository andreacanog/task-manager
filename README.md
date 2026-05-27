# TaskManager API

A Rails 8 API-only backend powering a Trello-style task management app. Built with GraphQL-Ruby and JWT authentication.

Live demo: [task-manager-client-5dxs.onrender.com](https://task-manager-client-5dxs.onrender.com)

## What it does

Provides a GraphQL API for managing boards, lists, and tasks with per-user data isolation. All queries and mutations are authenticated via JWT.

## Tech Stack

| Layer | Technology |
|---|---|
| Framework | Rails 8 (API-only) |
| API | GraphQL-Ruby |
| Auth | JWT + bcrypt |
| Database | SQLite (dev) / PostgreSQL (prod) |
| CI | RuboCop, bundler-audit |
| Deployment | Render |

## Data model

- **User** has many Boards
  - **Board** has many Lists (ordered by position)
    - **List** has many Tasks (ordered by position)

## API highlights

- **Authentication** — `signUp` and `signIn` mutations return a JWT; all other operations require a valid `Authorization: Bearer <token>` header
- **Authorization** — every query and mutation scopes data to `current_user` by traversing the full ownership chain (`task → list → board → user`)
- **Reordering** — `ReorderLists` and `ReorderTasks` mutations accept a new position array and persist the order to the database
- **Error handling** — mutations return structured `errors` arrays rather than raising exceptions; auth failures return GraphQL errors caught by the Apollo `onError` link on the client

## Frontend

The React + Apollo client lives in a separate repo: [task-manager-client](https://github.com/your-username/task-manager-client)
