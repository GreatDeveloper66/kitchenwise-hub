# Clones every KitchenWise service repo into this folder, next to the hub files.
# Run from the hub root:  .\scripts\clone-all.ps1
# Existing folders are skipped, so it is safe to run again.

$owner = "GreatDeveloper66"
$repos = @(
    "kitchenwise-frontend",
    "user-auth-service",
    "kitchenwise-diet-profile-service",
    "kitchenwise-meal-plan-service",
    "kitchenwise-plan-storage-service",
    "kitchenwise-grocery-service",
    "kitchenwise-recipe-service"
)

$root = Split-Path -Parent $PSScriptRoot

foreach ($repo in $repos) {
    $target = Join-Path $root $repo
    if (Test-Path $target) {
        Write-Host "skip   $repo (folder exists)"
        continue
    }
    Write-Host "clone  $repo"
    git clone "https://github.com/$owner/$repo.git" $target
}

Write-Host ""
Write-Host "Done. Each service needs its own .env (see each repo's .env.example or CLAUDE.md)."
