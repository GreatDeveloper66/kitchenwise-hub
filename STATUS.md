# KitchenWise status

Last updated: 2026-12-09

Update this file at the end of every work session. The top section is what to read when coming back after time away.

## Where I left off

The hub repo was set up on 2026-12-09. Before that, the most recent work (late November) was on three feature branches that are pushed but not merged:

- **kitchenwise-recipe-service** `feature/estimated-costs`: AI-estimated ingredient costs and a recipe total.
- **kitchenwise-frontend** `feature/plan-screen`: the Plan screen.
- **kitchenwise-frontend** `feature/meal-detail`: the meal detail screen with an on-demand recipe. It is built on top of `feature/plan-screen`, so merging it brings in both.

This section was rebuilt from the git history, not from notes. Correct it if it's wrong.

## Next step

1. **recipe-service:** the 2 modified files on `feature/estimated-costs` (`CLAUDE.md`, `src/controllers/recipeControllers.ts`) differ from the last commit only in line endings (CRLF vs LF), with no content changes. Discard them with `git checkout -- .` or commit them; don't leave them hanging.
2. **recipe-service:** test `POST /api/get-recipe` on `feature/estimated-costs` (Postman), confirm the JSON, then merge into `main`. Backend first, frontend after.
3. **frontend:** merge `feature/plan-screen`, then `feature/meal-detail`, into `main` (or just `feature/meal-detail`, which contains both).
4. **user-auth-service:** delete the `forgot-password` branch. It is fully merged into `master`.

## Open branches

| Repo | Branch | Ahead of main | Pushed | Purpose | Action |
|---|---|---|---|---|---|
| kitchenwise-recipe-service | `feature/estimated-costs` | 2 | yes | AI-estimated ingredient costs, recipe total, "null" preparation fix | Test, then merge |
| kitchenwise-frontend | `feature/plan-screen` | 1 | yes | Plan screen: per-meal foods, macros, prices | Merge |
| kitchenwise-frontend | `feature/meal-detail` | 2 (includes plan-screen) | yes | Meal detail screen with on-demand recipe | Merge after plan-screen |
| user-auth-service | `forgot-password` | 0 (17 behind) | yes | Already merged | Delete |

Rule: one branch per feature, merged within days, deleted after merging. Add a row here when a branch is created, remove it when merged.

## Repos at a glance

| Repo | Main branch | Last change on main | Deployed |
|---|---|---|---|
| kitchenwise-frontend | `main` | 2026-11-24 | not yet |
| user-auth-service | `master` | 2026-11-18 | yes |
| kitchenwise-diet-profile-service | `master` | 2026-11-18 | yes |
| kitchenwise-meal-plan-service | `main` | 2026-11-19 | yes |
| kitchenwise-plan-storage-service | `main` | 2026-11-17 | yes |
| kitchenwise-grocery-service | `master` | 2026-11-18 | yes |
| kitchenwise-recipe-service | `main` | 2026-11-18 | yes |

Deployment URLs are in [CLAUDE.md](CLAUDE.md).

## What works

**Backend.** All six services are deployed on Vercel and tested in Postman.

- user-auth: register, login (password or emailed code), forgot/reset password, profile, delete account, rate limits on guessing.
- diet-profile: CRUD, one profile per user.
- meal-plan: one-day priced plan (breakfast, lunch, dinner); meal images stored in Vercel Blob.
- plan-storage: save, get, update, delete the newest plan.
- grocery: up to 10 stores within a radius, with photos and opening hours.
- recipe: structured recipe for one meal (structured ingredients matched to a standard ingredient list).

**Frontend (on `main`).** Login, Register (signs you in), Onboarding (diet profile, then generate and save a plan), dashboard showing the saved plan with meal images, and a Profile page that edits the diet profile and rebuilds the plan.

## Not built yet

- Frontend: Grocery screen. Plan screen and meal detail/recipe are on open branches.
- Mock inventory service (grocery-aware pricing).
- Frontend deployment.

## Known issues

- meal-plan `/api/meal-plan-images` has not been tested against real OpenAI and Blob credentials.
- meal-plan, grocery, and recipe have no auth, so anyone with the URL can spend API credit.
- Frontend keeps tokens in localStorage (a simplification).
- user-auth: the `protect` middleware exists but isn't used; each route verifies the JWT inline. Logout doesn't revoke tokens.
- meal-plan: `test-dalle` always fails (DALL-E 3 retired); `meal-plan-with-price` ignores the model's `totalPrice`.
- `kitchenwise-frontend/CLAUDE.md` is stale: it lists Profile as not built, but it is on `main`.

Per-service details live in each repo's `CLAUDE.md`.

## Session log

Newest first. One or two lines per session: what changed and in which repo.

- **2026-12-09** (hub): added the sanitized Postman collection and Local/Vercel environment templates in `docs/postman/`. Meal-plan request bodies now use valid enum values.
- **2026-12-09** (hub): created kitchenwise-hub with STATUS, ROADMAP, DECISIONS, docs/contracts.md, and a clone script.
