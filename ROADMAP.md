# KitchenWise roadmap

Rough order, top first. Move items to STATUS.md's "What works" when they ship, and record anything decided along the way in DECISIONS.md.

## Now: finish what's in flight

- [ ] Test frontend `feature/recipe-costs` in the browser, then merge it (it includes `feature/plan-screen` and `feature/meal-detail`).
- [ ] Delete user-auth `forgot-password` (already merged).
- [ ] Refresh `kitchenwise-frontend/CLAUDE.md` (Profile is built; add Plan, meal detail, and recipe costs once merged).

## Alongside: automated testing

- [ ] Get GitHub Support to remove the billing lock so GitHub Actions can run the user-auth tests.
- [ ] Optional: pre-push hook in user-auth that runs `npm test`, then in each service as it gets tests.
- [ ] API tests for the other five services, using the same pattern. Include the reconnect fix in diet-profile.
- [ ] Daily smoke test of the deployed services, using the Postman collection without the paid AI routes.
- [ ] Frontend tests: Playwright for the main user path, Vitest for utilities.

## Next: complete the core app

- [ ] Grocery screen in the frontend, using grocery-service `find-grocery-markets-within-radius`.
- [ ] Test meal-plan `/api/meal-plan-images` with real OpenAI and Blob credentials.
- [ ] Deploy the frontend.

## Then: the differentiator

- [ ] Mock inventory service: a realistic store inventory and pricing dataset behind the same interface a real inventory API would use. Separate service; don't add it to grocery-service.
- [ ] Price recipes from the mock inventory instead of AI estimates, matching on `standardName`.
- [ ] Connect recipes to nearby stores from grocery-service.

## Hardening (before calling it portfolio-ready)

- [ ] Protect the unauthenticated AI routes (meal-plan, recipe) from abuse.
- [ ] Move tokens out of localStorage, or document the tradeoff clearly.
- [ ] meal-plan cleanup: fix or remove `test-dalle` and `test-gpt`; pin `/api/meal-plan` to one day.

## Later / maybe

- [ ] Plan history and favorites (plan-storage already keeps several plans per user; needs list and get-by-ID routes).
- [ ] Intake tracking for the dashboard summary card.
- [ ] Custom email domain for user-auth so emails don't land in spam.
