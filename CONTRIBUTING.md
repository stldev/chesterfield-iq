# Contributing

## Branching strategy

- `main` is the production branch. Do not push feature work directly to it.
- Create each change from the latest `main` branch.
- Use one branch per independent change:
  - `feature/<short-description>` for features
  - `fix/<short-description>` for bug fixes
  - `chore/<short-description>` for maintenance
  - `docs/<short-description>` for documentation
- Push commits to the feature branch and keep unrelated changes separate.

## Pull requests and preview deployments

1. Open a pull request targeting `main`; use a draft PR while work is in progress.
2. Deploy the PR head commit to a Firebase Hosting preview channel.
3. Review the preview URL and PR diff. A preview deployment must never update production.
4. Address requested changes and wait for required validation checks.
5. Merge only after explicit approval.
6. Production deployment is permitted only from the protected `main` branch.
7. Delete the feature branch after merging.

Use squash merging to keep the production history concise.

## Deployment safety

- Do not deploy production from feature branches, tags pointing to unmerged commits, or arbitrary commit SHAs.
- Preview deployments must identify the source branch, PR, and commit SHA.
- Production release versions should be created only from commits already merged into `main`.
- Do not bypass required checks or repository branch rules.
