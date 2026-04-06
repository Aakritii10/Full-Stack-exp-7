# Screenshots

Add at least these 4 screenshots before submission:

1. `01-login-request.png` — Postman request to `POST /api/auth/login` with valid credentials
2. `02-login-success.png` — 200 OK response from `/api/auth/login`
3. `03-user-endpoint-success.png` — `GET /api/user/profile` as `user1` returns 200 OK
4. `04-access-denied.png` — `GET /api/admin/dashboard` as `user1` returns 403 Forbidden (or add an extra screenshot showing admin success)

Recommended extras:
- Invalid credentials returning 401
- Request without Authorization header returning 401
- Admin accessing admin endpoint returning 200
