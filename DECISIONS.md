# KitchenWise decisions

A dated log of decisions and why they were made, so settled questions stay settled. Newest first. Add an entry whenever you choose between real alternatives. Dates marked "by" are the latest date the decision was already in place, taken from the repos; exact dates weren't recorded.

## 2026-12-28: Vitest for automated tests, starting with backend API tests

Backend services are tested through their routes with Vitest, Supertest, and an in-memory MongoDB, with paid and external services (OpenAI, Google Places, email) faked. Vitest over Jest because it handles ES modules and TypeScript with less setup and also covers the frontend. Tests live in each service's repo and run in GitHub Actions on every push. No Cucumber for now: it adds a layer to maintain without catching more bugs.

## 2026-12-09: Hub repo as the single source of truth

The `kitchenwise` folder is its own repo (`kitchenwise-hub`) holding project docs and tracking. Service repos sit inside it and are ignored by its `.gitignore`. No git submodules: they add friction on every commit and aren't worth it for a solo project. STATUS.md stands in for the version snapshot submodules would give. The Claude chat Project mirrors the hub; the hub wins if they disagree.

## By 2026-11-25: Recipe ingredient costs are AI estimates, labeled as such

No real price data exists, so recipe-service asks the model for a per-ingredient cost, rounds to cents, and sums the total itself (never trusts a model total). The UI must say "estimated". Real pricing comes later from the mock inventory service. (Merged into recipe-service `main` on 2026-12-28.)

## By 2026-11-24: One-day plans, regenerated only when the diet profile changes

A plan is breakfast, lunch, and dinner for one day. The frontend generates a new plan only when the diet profile changes, never on login, to avoid spending OpenAI credit.

## 2026-11-17: Plan storage keeps several plans per user

Every save adds a plan; get, update, and delete act on the newest. Leaves room for history or favorites later through new routes, without changing the current ones.

## 2026-11-17: Removed the TTL index on the user's login-code expiry

The TTL index deleted the whole user document 15 minutes after an unused login code. Never put a TTL index on a field of `User`.

## 2026-11-17: Per-account and per-IP brute-force limits in user-auth

Limits on wrong passwords, login codes, and reset tokens, stored on the user document, plus a per-IP throttle.

## 2026-11-17: Removed the Walmart lookup route from grocery-service

Unused by the frontend and Postman.

## By 2026-11-19: Meal images use GPT image models and Vercel Blob

DALL-E 3 was retired from the OpenAI API on 2026-05-12, and its links expired. Images are now generated with a GPT image model (configurable through `OPENAI_IMAGE_MODEL`) and stored in Vercel Blob so the URLs are permanent. Capped at 3 images per request because the route has no auth.

## By 2026-11-19: Node 26.x pinned on meal-plan and plan-storage

Vercel discontinued Node 20.x, and builds pinned to it fail.

## By 2026-11-18: Recipe ingredients are structured, and get-recipe is POST

Ingredients are `{ name, standardName, quantity, unit, preparation, display }` instead of strings, so they can be matched against grocery data. `get-recipe` moved from GET to POST because some clients and proxies drop GET bodies.

## Before 2026-11: Vercel project names keep the old repo names

Renaming a Vercel project changes its URL. The repos were renamed to `kitchenwise-*`, but the Vercel projects and URLs were not, on purpose.

## Before 2026-11: Tokens in localStorage (simplification)

Simple to build, but any script on the page can read them. Open question; revisit during hardening.

## Before 2026-11: Mock inventory service for grocery-aware recipes

Real store inventory APIs aren't available to us. The plan is a mock service with a realistic dataset behind the same interface a real API would use, so it could be swapped later.

## Before 2026-11: Retired the BFF and old services

The backend-for-frontend, old meal-plan-profile-service, and old meal-planner-app frontend are retired and kept only in `_archive\`. The frontend calls each service directly.

## Before 2026-11: Name is KitchenWise

Checked against the App Store and USPTO. No trademark filed (budget).
