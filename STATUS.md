# KitchenWise status

Last updated: 2026-12-28

Update this file at the end of every work session. The top section is what to read when coming back after time away.

## Where I left off

2026-12-28: tested `POST /api/get-recipe` in Postman and merged `feature/estimated-costs` into recipe-service `main`. Recipes now return AI-estimated ingredient costs and a recipe total.

The frontend work is still unmerged: three stacked branches, each built on the one before it, all pushed.

- **kitchenwise-frontend** `feature/plan-screen`: the Plan screen.
- **kitchenwise-frontend** `feature/meal-detail`: the meal detail screen with an on-demand recipe.
- **kitchenwise-frontend** `feature/recipe-costs`: shows the estimated recipe and meal costs, labeled as estimates. It contains the other two, so merging it brings in all three. It is only on GitHub until it is checked out locally.

## Next step

1. **frontend:** check out `feature/recipe-costs`, test the Plan and meal detail screens in the browser, then merge it into `main`. Delete all three frontend branches afterward.
2. **user-auth-service:** delete the `forgot-password` branch. It is fully merged into `master`.
3. **frontend:** refresh `kitchenwise-frontend/CLAUDE.md` (Profile is built; add Plan, meal detail, and recipe costs after merging).
4. **frontend:** start the Grocery screen.

## Open branches

| Repo | Branch | Ahead of main | Pushed | Purpose | Action |
|---|---|---|---|---|---|
| kitchenwise-frontend | `feature/plan-screen` | 1 | yes | Plan screen: per-meal foods, macros, prices | Merged by recipe-costs; delete after |
| kitchenwise-frontend | `feature/meal-detail` | 2 (includes plan-screen) | yes | Meal detail screen with on-demand recipe | Merged by recipe-costs; delete after |
| kitchenwise-frontend | `feature/recipe-costs` | 4 (includes both above) | yes | Show AI-estimated recipe and meal costs, labeled as estimates | Test in browser, then merge |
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
| kitchenwise-recipe-service | `main` | 2026-12-28 | yes |

Deployment URLs are in [CLAUDE.md](CLAUDE.md).

## What works

**Backend.** All six services are deployed on Vercel and tested in Postman.

- user-auth: register, login (password or emailed code), forgot/reset password, profile, delete account, rate limits on guessing.
- diet-profile: CRUD, one profile per user.
- meal-plan: one-day priced plan (breakfast, lunch, dinner); meal images stored in Vercel Blob.
- plan-storage: save, get, update, delete the newest plan.
- grocery: up to 10 stores within a radius, with photos and opening hours.
- recipe: structured recipe for one meal (structured ingredients matched to a standard ingredient list), with AI-estimated ingredient costs and a total.

**Frontend (on `main`).** Login, Register (signs you in), Onboarding (diet profile, then generate and save a plan), dashboard showing the saved plan with meal images, and a Profile page that edits the diet profile and rebuilds the plan.

## Not built yet

- Frontend: Grocery screen. Plan screen, meal detail/recipe, and recipe costs are on open branches.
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

- **2026-12-28** (recipe-service, hub): tested and merged `feature/estimated-costs` into `main`, and deleted the branch. Added the untracked frontend branch `feature/recipe-costs` to the docs.
- **2026-12-09** (recipe-service): discarded CRLF-only changes on `feature/estimated-costs`. Fixed the meal-plan budget/diet values in the working Postman collection.
- **2026-12-09** (hub): added the sanitized Postman collection and Local/Vercel environment templates in `docs/postman/`. Meal-plan request bodies now use valid enum values.
- **2026-12-09** (hub): created kitchenwise-hub with STATUS, ROADMAP, DECISIONS, docs/contracts.md, and a clone script.
