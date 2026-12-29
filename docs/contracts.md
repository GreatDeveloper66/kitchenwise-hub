# KitchenWise API contracts

Every route across the services, and who calls it. Compiled on 2026-12-09 from each repo's `CLAUDE.md`. When a route changes, update the service's `CLAUDE.md` and this file in the same session.

Order of trust when sources disagree: the code, then the Postman collection (`docs/postman/`), then this file and the READMEs.

## How the pieces connect

```
                    ┌──────────────────┐
                    │ kitchenwise-     │
                    │ frontend         │
                    └────────┬─────────┘
     ┌────────────┬──────────┼────────────┬─────────────┬────────────┐
     ▼            ▼          ▼            ▼             ▼            ▼
 user-auth   diet-profile  meal-plan  plan-storage   grocery      recipe
 (issues     (JWT)         (no auth)  (JWT)          (no auth)    (no auth)
  JWT)
```

- user-auth issues JWTs with payload `{ id }`. diet-profile and plan-storage verify them with the same `JWT_SECRET`.
- A stored diet profile can be posted to meal-plan as-is.
- meal-plan returns `{ success, data }`. The frontend unwraps `data` before sending a plan to `/api/meal-plan-images`, plan-storage, or recipe (one meal at a time).
- recipe's `standardName` values are hand-copied from grocery-service `data/foods_prices.ts`.
- Services don't call each other. The frontend does all the wiring.

## Shared shapes

**Diet profile** (diet-profile model; meal-plan input)
```json
{ "age": 37, "sex": "female", "weight": 65, "height": 175,
  "activityLevel": "moderate", "dietaryPreferences": ["Normal"], "budgetLevel": "Normal" }
```
`sex`: `male | female` (meal-plan also accepts `other`; diet-profile rejects it). `weight` kg, `height` cm. `activityLevel`: `sedentary | light | moderate | active | very active`. `dietaryPreferences`: `Normal | Keto | High Protein | Vegetarian | Vegan`. `budgetLevel`: `Minimal | Normal | Premium`.

**MealPlan** (meal-plan `data`; plan-storage `mealPlan`)
```
{ id, date, meals: [{ id, name: "breakfast"|"lunch"|"dinner", image?, price?,
  foods: [{ id, name, calories, protein, carbs, fat, quantity? }] }] }
```
`image` and `price` are optional on stored plans. Meal names are lowercase in every backend.

## user-auth-service

Base: https://user-auth-service-xi.vercel.app · Frontend client: `authService`

| Method | Route | Auth | Body |
|---|---|---|---|
| GET | /api/health | none | — |
| GET | /api/hello | none | — (test) |
| POST | /api/register | none | `firstName`, `lastName`, `email`, `password`, `phone` |
| POST | /api/login | none | `email` or `phone`, plus `password` or `code` |
| POST | /api/logout | header present (not verified) | — |
| GET | /api/profile | Bearer | — |
| PATCH | /api/update-profile | Bearer | `firstName`, `lastName`, `phone` |
| DELETE | /api/delete-user | Bearer | — |
| POST | /api/forgot-password | none | `email` |
| POST | /api/reset-password | none | `email`, `token`, `newPassword` |
| POST | /api/send-login-code | none | `email` |
| POST | /api/login-with-code | none | `email`, `code` |

Register and login return `{ message, user: { id, email, firstName, lastName }, token }`. Tokens last 1 day.

On `feature/api-tests` (not merged as of 2026-12-28): `/api/health` returns 200 `{ status: "ok", database: "connected" }` or 503 `{ status: "error", database: "unreachable" }`, and routes that use the database return 503 `{ message }` when it can't be reached (previously a 500 after 10 seconds). `profile` and `update-profile` return only `_id`, `firstName`, `lastName`, `email`, `phone`, `createdAt`, and `updatedAt`. A missing or invalid token is always 401, and a phone number already in use is 400.

## kitchenwise-diet-profile-service

Base: https://meal-plan-diet-profile-service.vercel.app · Frontend client: `dietProfileService` · All `/api` routes except health and hello need Bearer.

| Method | Route |
|---|---|
| GET | /api/health |
| GET | /api/hello (test) |
| POST | /api/create-nutritional-profile |
| GET | /api/get-nutritional-profile |
| PATCH | /api/update-nutritional-profile |
| DELETE | /api/delete-nutritional-profile |

Body: the diet profile above. One profile per user (create returns 409 if one exists). PATCH changes only fields present.

## kitchenwise-meal-plan-service

Base: https://ai-meal-planner-backend.vercel.app · Frontend client: `mealPlanService` · No auth. No `/api/health`.

| Method | Route | Body | `data` on success |
|---|---|---|---|
| GET | / | — | plain text |
| POST | /api/meal-plan | diet profile | `MealPlan` |
| POST | /api/meal-plan-with-price | diet profile | `MealPlanWithPrice` (one day, `price` per meal) |
| POST | /api/meal-plan-images | `MealPlan` (max 3 meals) | `{ MealPlanImagesUrls: [{ mealImageUrl }] }` |
| POST | /api/test-gpt | `{ prompt? }` | not enveloped: `{ text }` |
| POST | /api/test-dalle | `{ prompt? }` | not enveloped; always fails (DALL-E 3 retired) |

Envelope: `{ success: true, data }` or `{ success: false, error }` (400, 404, 500).

## kitchenwise-plan-storage-service

Base: https://meal-planner-user-meal-plan-service.vercel.app · Frontend client: `planStorageService` · All `/api` routes need Bearer.

| Method | Route | Success response |
|---|---|---|
| GET | / | text |
| GET | /health (not under /api) | `{ status, timestamp }` |
| POST | /api/create-user-meal-plan | 201, saved document |
| GET | /api/get-user-meal-plan | 200, newest plan or `null` |
| PATCH | /api/update-user-meal-plan | 200, echoes `{ date, mealPlan }`; updates newest |
| DELETE | /api/delete-user-meal-plan | 200, `{ acknowledged, deletedCount }`; deletes newest |

Body (create, update): `{ date, mealPlan }`, where `mealPlan` is the `MealPlan` above. Errors: 401 `{ error }`, 400 `{ message, errors }`, 500 `{ message }`.

## kitchenwise-grocery-service

Base: https://meal-plan-grocery-service.vercel.app · Frontend client: `groceryService` · No auth.

| Method | Route |
|---|---|
| POST | /api/find-grocery-markets-within-radius |
| GET | /api/health |
| GET | /api/hello (test) |

Body: `{ latitude, longitude, radius }` (meters, greater than 0, max 50,000). Response: `{ status, statusText, places: [...] }`, up to 10 supermarkets and grocery stores with address, hours, rating, and at most one short-lived photo URL each (display, don't store).

## kitchenwise-recipe-service

Base: https://meal-recipe-service.vercel.app · Frontend client: `recipeService` · No auth.

| Method | Route |
|---|---|
| GET | /api/health |
| POST | /api/get-recipe |

Body: one meal, `{ id, name, foods: [...] }` (non-empty `foods`).

Response: `{ title, servings, prepTime, cookTime, description, ingredients, directions, estimatedTotalCost }`. Each ingredient: `{ name, standardName, quantity, unit, preparation, display, estimatedCost }`. `unit`: `g | ml | oz | lb | each | tsp | tbsp | cup | slice`. `standardName` is an entry from the standard ingredient list or `null`. Costs are AI estimates in USD. Errors: 400 `{ error, details }`, 502 `{ error }`.

Note: `estimatedCost` and `estimatedTotalCost` have been on recipe-service `main` since 2026-12-28. The frontend starts showing them when `feature/recipe-costs` is merged.

## Frontend environment variables

Each ends in `/api`: `VITE_AUTH_API_URL`, `VITE_DIET_PROFILE_API_URL`, `VITE_MEAL_PLAN_API_URL`, `VITE_PLAN_STORAGE_API_URL`, `VITE_GROCERY_API_URL`, `VITE_RECIPE_API_URL`. Only the auth, diet-profile, and plan-storage clients attach the Bearer token.
