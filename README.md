# kitchenwise-hub

Project hub for **KitchenWise**, an AI-powered meal planning app with grocery-aware recipes.

This repo holds the project's documentation and tracking, not its code. The code lives in seven separate repos that are cloned into this folder and ignored by this repo's `.gitignore`.

| File | What it's for |
|---|---|
| [STATUS.md](STATUS.md) | Where things stand right now, open branches, and where I left off. Read this first. |
| [ROADMAP.md](ROADMAP.md) | What's planned, in rough order. |
| [DECISIONS.md](DECISIONS.md) | Dated log of decisions and the reasons behind them. |
| [docs/contracts.md](docs/contracts.md) | Every route across all services, and who calls it. |
| [CLAUDE.md](CLAUDE.md) | Shared conventions for Claude Code and other AI tools. |
| [design/](design/) | Wireframes and theme notes. |

## Set up on a new machine

```powershell
git clone https://github.com/GreatDeveloper66/kitchenwise-hub.git kitchenwise
cd kitchenwise
.\scripts\clone-all.ps1
```

## Repos

- [kitchenwise-frontend](https://github.com/GreatDeveloper66/kitchenwise-frontend)
- [user-auth-service](https://github.com/GreatDeveloper66/user-auth-service)
- [kitchenwise-diet-profile-service](https://github.com/GreatDeveloper66/kitchenwise-diet-profile-service)
- [kitchenwise-meal-plan-service](https://github.com/GreatDeveloper66/kitchenwise-meal-plan-service)
- [kitchenwise-plan-storage-service](https://github.com/GreatDeveloper66/kitchenwise-plan-storage-service)
- [kitchenwise-grocery-service](https://github.com/GreatDeveloper66/kitchenwise-grocery-service)
- [kitchenwise-recipe-service](https://github.com/GreatDeveloper66/kitchenwise-recipe-service)
