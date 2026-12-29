# KitchenWise status

Last updated: 2026-12-28

Update this file at the end of every work session. The top section is what to read when coming back after time away.

## Where I left off

2026-12-28: merged and deployed two backend changes.

- **recipe-service:** recipes now return AI-estimated ingredient costs and a recipe total.
- **user-auth-service:** 70 automated API tests, a database connection that retries, and a health check that reports the database. The tests found five bugs, all fixed and live.

GitHub Actions is set up in user-auth-service but has never run: GitHub reports the account is locked due to a billing issue. The tests pass locally.

The frontend work is still unmerged: three stacked branches, each built on the one before it. `feature/recipe-costs` is checked out locally and contains the other two, so merging it brings in all three. Testing it stopped when registration failed because Atlas had paused the free cluster. The cluster is running again.

## Next step

1. **GitHub billing lock (not blocking; run `npm test` locally meanwhile):**
   - Probably left over from an old paid Copilot subscription whose 2025 renewals failed on an old card. The account is now on Copilot Free.
   - Check Payment history for anything unpaid, then ask GitHub Support (support.github.com) to confirm nothing is owed and remove the lock. Don't update the card first: that can trigger a new charge.
   - Until it's cleared, optionally disable the "Tests" workflow in user-auth's Actions tab so pushes don't show a red X. Once cleared, turn it back on, rerun it, and confirm it passes.
   - Decide whether to add a pre-push hook to user-auth that runs `npm test` before every push.
2. **frontend:** on `feature/recipe-costs`, test registration and the Plan and meal detail screens in the browser, then merge it into `main`. Delete all three frontend branches afterward.
3. **user-auth-service:** delete the merged branches `feature/api-tests` and `forgot-password`.
4. **frontend:** refresh `kitchenwise-frontend/CLAUDE.md` (Profile is built; add Plan, meal detail, and recipe costs after merging).
5. **Automated tests:** copy the user-auth pattern to diet-profile next, including the reconnect fix.
6. **frontend:** start the Grocery screen.

## Open branches

| Repo | Branch | Ahead of main | Pushed | Purpose | Action |
|---|---|---|---|---|---|
| kitchenwise-frontend | `feature/plan-screen` | 1 | yes | Plan screen: per-meal foods, macros, prices | Merged by recipe-costs; delete after |
| kitchenwise-frontend | `feature/meal-detail` | 2 (includes plan-screen) | yes | Meal detail screen with on-demand recipe | Merged by recipe-costs; delete after |
| kitchenwise-frontend | `feature/recipe-costs` | 4 (includes both above) | yes | Show AI-estimated recipe and meal costs, labeled as estimates | Test in browser, then merge |
| user-auth-service | `feature/api-tests` | 0 | yes | Already merged | Delete |
| user-auth-service | `forgot-password` | 0 (17 behind) | yes | Already merged | Delete |

Rule: one branch per feature, merged within days, deleted after merging. Add a row here when a branch is created, remove it when merged.

## Repos at a glance

| Repo | Main branch | Last change on main | Deployed |
|---|---|---|---|
| kitchenwise-frontend | `main` | 2026-11-24 | not yet |
| user-auth-service | `master` | 2026-12-28 | yes |
| kitchenwise-diet-profile-service | `master` | 2026-11-18 | yes |
| kitchenwise-meal-plan-service | `main` | 2026-11-19 | yes |
| kitchenwise-plan-storage-service | `main` | 2026-11-17 | yes |
| kitchenwise-grocery-service | `master` | 2026-11-18 | yes |
| kitchenwise-recipe-service | `main` | 2026-12-28 | yes |

Deployment URLs are in [CLAUDE.md](CLAUDE.md).

## What works

**Backend.** All six services are deployed on Vercel and tested in Postman.

- user-auth: register, login (password or emailed code), forgot/reset password, profile, delete account, rate limits on guessing. Automated API tests (`npm test`).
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
- diet-profile connects to MongoDB once at startup and never retries, so it stays broken after an outage until it restarts. Already fixed in user-auth.
- GitHub Actions doesn't run: the GitHub account is locked due to a billing issue (seen 2026-12-28).
- Atlas pauses free clusters after 30 days of inactivity.
- Frontend keeps tokens in localStorage (a simplification).
- user-auth: logout doesn't revoke tokens.
- meal-plan: `test-dalle` always fails (DALL-E 3 retired); `meal-plan-with-price` ignores the model's `totalPrice`.
- `kitchenwise-frontend/CLAUDE.md` is stale: it lists Profile as not built, but it is on `main`.

Per-service details live in each repo's `CLAUDE.md`.

## Session log

Newest first. One or two lines per session: what changed and in which repo.

- **2026-12-28** (user-auth-service): added API tests, a CI workflow, the reconnect fix, and the database health check, fixed the five bugs the tests found, and merged `feature/api-tests` into `master`.
- **2026-12-28** (recipe-service, hub): tested and merged `feature/estimated-costs` into `main`, and deleted the branch. Added the untracked frontend branch `feature/recipe-costs` to the docs.
- **2026-12-09** (recipe-service): discarded CRLF-only changes on `feature/estimated-costs`. Fixed the meal-plan budget/diet values in the working Postman collection.
- **2026-12-09** (hub): added the sanitized Postman collection and Local/Vercel environment templates in `docs/postman/`. Meal-plan request bodies now use valid enum values.
- **2026-12-09** (hub): created kitchenwise-hub with STATUS, ROADMAP, DECISIONS, docs/contracts.md, and a clone script.
