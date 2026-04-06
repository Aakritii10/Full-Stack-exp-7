# Postman

## Import
1. Open Postman → **Import**
2. Import the collection: `Exp-7-RBAC.postman_collection.json`
3. (Optional) Import the environment: `Exp-7-RBAC.postman_environment.json`
4. Select the environment **Exp-7 Local**

## Screenshot mapping (recommended)
Save screenshots into `../screenshots/` with these names:

- `01-login-request.png`
  - Request: **Auth (USER) → POST /api/auth/login (USER)** (show Authorization tab / credentials)
- `02-login-success.png`
  - Response: same request showing **200 OK** + JSON body
- `03-user-endpoint-success.png`
  - Request: **USER role tests → GET /api/user/profile (USER -> 200)**
- `04-access-denied.png`
  - Request: **USER role tests → GET /api/admin/dashboard (USER -> 403)** (show **403 Forbidden**)

Optional extra (good to include if you want):
- No auth: **USER role tests → GET /api/user/profile (no auth -> 401)**
- Admin success: **ADMIN role tests → GET /api/admin/dashboard (ADMIN -> 200)**
