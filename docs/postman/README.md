# KitchenWise Postman collection

The tested source of truth for routes and request bodies. Sanitized: no tokens, passwords, emails, or phone numbers are stored here.

| File | What it is |
|---|---|
| `kitchenwise.postman_collection.json` | Every route, one folder per service, one request per route. |
| `kitchenwise-local.template.postman_environment.json` | Base URLs for local runs (`http://localhost:3000`), secrets empty. |
| `kitchenwise-vercel.template.postman_environment.json` | Deployed Vercel base URLs, secrets empty. |

## Setup

1. In Postman, **Import** all three files.
2. Open each environment and fill in the **current value** of `testEmail`, `testPassword`, and `testPhone`. Current values stay on your machine; Postman doesn't sync or export them by default.
3. Pick **KitchenWise Local** or **KitchenWise Vercel** in the environment dropdown.
4. Run **Register** or **Login**. A test script saves the returned JWT to `{{authToken}}`, and every protected request uses it.

For the reset and login-code flows, copy the 6-digit code from the email into `resetToken` or `loginCode` before sending.

Locally, every service runs on port 3000, so start only the one you're testing.

## Variables

| Variable | Used by |
|---|---|
| `authBaseUrl`, `dietProfileBaseUrl`, `mealPlanBaseUrl`, `planStorageBaseUrl`, `groceryBaseUrl`, `recipeBaseUrl` | Request URLs |
| `authToken` | Bearer auth on protected routes (set automatically) |
| `testEmail`, `testPassword`, `testPhone` | Register, login, profile update |
| `newPassword`, `resetToken`, `loginCode` | Reset password and login-with-code |

## Keeping it in sync

When you change requests in Postman, export the collection to the kitchenwise folder root (the raw export is gitignored) and ask Claude to re-sanitize it into this folder. Never commit a raw export or a filled-in environment.
