# Platzi Play

## Run the application

Build and start the application and its PostgreSQL database, with automatic
rebuilds when application code or build configuration changes:

```sh
docker compose up --build --watch app
```

The application is available at <http://localhost:8080>. PostgreSQL is only
reachable by the other Compose services. Set `POSTGRES_DB`, `POSTGRES_USER`,
and `POSTGRES_PASSWORD` in the environment to override the local defaults.
Compose rebuilds and restarts `app` when files under `src/`, `pom.xml`, or
`Dockerfile` change. This requires Docker Compose 2.22.0 or later.

## Open the development container

Open the project in VS Code and choose **Reopen in Container**. The
devcontainer starts PostgreSQL but does not publish an application port or
start the Spring Boot application automatically. To run it with automatic
rebuilds, run this from a host terminal with Docker Compose (the VS Code
devcontainer edits the same project files):

```sh
docker compose up --build --watch app
```
