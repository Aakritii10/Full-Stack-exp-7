# Experiment 7 — Role-Based Authorization (RBAC) with Spring Boot

This project demonstrates authentication + role-based authorization using Spring Security.

## Tech
- Spring Boot (Maven)
- Spring Security (HTTP Basic)
- Spring Data JPA + H2 (in-memory DB)

## Roles
- `ROLE_USER`
- `ROLE_ADMIN`

## Endpoints
- `GET /api/public/hello` → public
- `GET /api/user/profile` → USER or ADMIN
- `GET /api/admin/dashboard` → ADMIN only
- `POST /api/auth/login` → "login" endpoint (uses Basic Auth and returns the authenticated principal)

## Demo Users
Created automatically at startup:
- `user1` / `user123` → ROLE_USER
- `admin1` / `admin123` → ROLE_ADMIN

## Run
Prerequisite: install **JDK 17** and ensure `java` is on PATH (or set `JAVA_HOME`).

If you see `java` is not recognized, follow the Windows setup guide: `SETUP-WINDOWS.md`.

```bash
# Windows:
./mvnw.cmd spring-boot:run

# macOS/Linux:
./mvnw spring-boot:run
```

## Run tests
```bash
./mvnw.cmd test
```

## Postman testing
You can either create requests manually, or import the provided Postman files:
- Collection: `postman/Exp-7-RBAC.postman_collection.json`
- Environment (optional): `postman/Exp-7-RBAC.postman_environment.json`

For a screenshot-by-screenshot checklist using the collection, see: `postman/README.md`.

In Postman:
1. Import the collection JSON
2. (Optional) Import the environment JSON and select it
3. Send requests in this order for screenshots: login → user endpoint → admin forbidden (as USER) → admin success (as ADMIN)

### 1) Public endpoint (no auth)
- `GET http://localhost:8080/api/public/hello`

### 2) Login (Basic Auth)
- `POST http://localhost:8080/api/auth/login`
- Authorization tab → Basic Auth
  - user: `user1`, pass: `user123` (or admin)

### 3) USER allowed
- `GET http://localhost:8080/api/user/profile` with `user1`

### 4) USER forbidden (403)
- `GET http://localhost:8080/api/admin/dashboard` with `user1`

### 5) No token / no auth (401)
- `GET http://localhost:8080/api/user/profile` without Authorization header

## Expected HTTP status behavior
- `401 Unauthorized` → no/invalid credentials provided
- `403 Forbidden` → authenticated, but role is insufficient for the endpoint

## Quick CLI demo (optional)
After starting the server, you can run a script that prints the real HTTP status codes:

```powershell
./scripts/demo-requests.ps1
```

## Screenshots
Put required screenshots in `screenshots/`:
- `01-login-request.png`
- `02-login-success.png`
- `03-user-endpoint-success.png`
- `04-access-denied.png`

(You’ll capture these from Postman after running the app.)

## Optional: generate a Postman/Newman HTML report
If you want a printable, screenshot-friendly run log of all requests (200/401/403), run:

```powershell
./scripts/run-newman.ps1
```

It writes an HTML report into `reports/`.
