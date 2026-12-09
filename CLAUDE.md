# KitchenWise

AI-powered meal planning app with grocery-aware recipes. Portfolio project by Adam. Six Node.js microservices plus a React frontend, each in its own git repo under this folder.

This folder is the `kitchenwise-hub` repo (docs and tracking only). Each service subfolder is an independent repo with its own branch, remote, and `.env`, ignored by the hub's `.gitignore`. Run git commands for service code inside the relevant subfolder; run them here only for hub docs.

## Hub docs (the single source of truth)

- `STATUS.md`: read it at the start of a session. It has where Adam left off, the next step, and every open branch.
- `ROADMAP.md`: planned work in order.
- `DECISIONS.md`: settled decisions and why. Don't reopen one without saying so.
- `docs/contracts.md`: every route across services and who calls it.

When a session ends, or when Adam says he's stopping, update `STATUS.md`: "Where I left off", "Next step", the open branches table, and one line in the session log. When a branch is created or merged, update the open branches table. When a route changes, update the service's `CLAUDE.md` and `docs/contracts.md` together. When a real choice is made between alternatives, add it to `DECISIONS.md`.

## Repos

GitHub owner: `GreatDeveloper66`. Folder name = GitHub repo name.

| Folder | Responsibility | Branch | Vercel base URL |
|---|---|---|---|
| kitchenwise-frontend | React + TypeScript frontend | main | (not deployed) |
| user-auth-service | Registration, login, JWT issuance | master | https://user-auth-service-xi.vercel.app |
| kitchenwise-diet-profile-service | Diet profile storage (MongoDB) | master | https://meal-plan-diet-profile-service.vercel.app |
| kitchenwise-meal-plan-service | AI meal plan generation (OpenAI) | main | https://ai-meal-planner-backend.vercel.app |
| kitchenwise-plan-storage-service | Saved meal plan storage (MongoDB, JWT-protected) | main | https://meal-planner-user-meal-plan-service.vercel.app |
| kitchenwise-grocery-service | Grocery store discovery by radius (Google Places) | master | https://meal-plan-grocery-service.vercel.app |
| kitchenwise-recipe-service | AI recipe generation (OpenAI) | main | https://meal-recipe-service.vercel.app |

Note the branch names differ between repos (main vs master). Check before pushing.

Vercel project names and URLs still use the old repo names on purpose. Renaming a Vercel project changes its URL. Never rename them or "fix" the URLs to match repo names. The Google Cloud project ID `meal-plan-grocery-service` is also unrelated to the repo name.

## Off limits

`_archive\` holds retired code: the old backend-for-frontend, the old meal-plan-profile-service, and the old meal-planner-app frontend. Do not read it for patterns, build on it, or revive it. `design\` holds wireframes and theme notes and is reference only.

## Shared backend conventions

- All deployed on Vercel, but the stacks differ:
  - Express + TypeScript with `dev`/`build`/`start` scripts: meal-plan, plan-storage, recipe.
  - Express + plain JavaScript: user-auth, diet-profile. `src/server.js` exports the app for Vercel and listens only when run directly with `npm run dev`. No real build step.
  - Vercel functions in `api/` (TypeScript, no Express, no npm scripts): grocery. Run it locally with `npx vercel dev`.
- meal-plan and plan-storage pin `"engines": { "node": "26.x" }`. Vercel discontinued 20.x, and builds pinned to it fail.
- Services that can run locally default to port 3000, so only one runs at a time unless `PORT` is set in its `.env`.
- `user-auth-service` issues JWTs with payload `{ id }`. diet-profile and plan-storage verify them and must use the same `JWT_SECRET`. meal-plan, grocery, and recipe have no auth.
- All three Mongo services (user-auth, diet-profile, plan-storage) read the full connection string from `MONGO_URI`.
- Every service allows CORS from all origins. The Express services use `cors()` (recipe restricts it if `CORS_ORIGIN` is set); grocery uses `applyCors()` in `services/helpers/cors.ts`, which each `api/` handler calls first.
- Protected routes take `Authorization: Bearer <token>`. The user ID comes from the verified token, never from the request body.
- The Postman collection in `docs/postman/` is the tested source of truth for routes and request bodies. It is sanitized: secrets are `{{variables}}` filled in from local Postman environments. Where a README disagrees with it, trust the code first, then Postman, and flag the README as stale.

## Product decisions already made

- Name: KitchenWise.
- Differentiator: grocery-aware recipe generation, where recipes tie to store inventory and pricing. Real inventory APIs are not available, so the plan is a mock inventory service with a realistic dataset behind the same interface a real API would use.
- Recipe ingredients are structured fields (name, quantity, unit), not strings, so they can be matched against grocery data.

## How to work with Adam

- Before proposing any new service, endpoint, or component, search the repos for an existing one. Do not build duplicates.
- If unsure whether something exists, ask before building it.
- Match existing contracts (routes, request bodies, response shapes) rather than inventing new ones. If a contract change is needed, say which other repos it breaks.
- Say plainly when something is a simplification (for example, tokens in localStorage).
- Environment: Windows, PowerShell, Node managed with nvm-windows. Give Windows commands and paths.

## Secrets

Never commit `.env` files, API keys, JWTs, or passwords. Never commit a raw Postman export or a filled-in Postman environment; only the sanitized files in `docs/postman/` belong in git. Never copy values from a Postman environment into code, tests, or docs.
