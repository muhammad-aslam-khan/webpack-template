## Update Notes for `gh-pages` Github Branch For Live Demo of Build App (Maintainer Reference)

The following steps describe how to update the GitHub Pages deployment after making changes to the source code on the `main` branch.

### Step 0: DEPLOY BRANCH (First Time Only)

Make a new branch only if it has not been initialized already. You only need to do this the first time you deploy.

```bash
git branch gh-pages
```

### Step 1: Check and Commit Your Changes

Make sure all your work is committed before switching branches.

```bash
git status
```

This displays modified, untracked, and staged files so you can identify anything that still needs committing.

Commit your changes to `main` before proceeding.

### Step 2: Switch to the Deployment Branch and Synchronize

```bash
git checkout gh-pages && git merge main --no-edit
```

This command performs two operations:

- `git checkout gh-pages` switches to the deployment branch.
- `git merge main --no-edit` merges the latest changes from `main` into `gh-pages`, keeping the deployment branch synchronized with the source branch.

### Step 3: Generate the Production Build

```bash
npm run build
```

Webpack bundles the application and generates the production files inside the `dist` directory.

### Step 4: Commit the Build Files

```bash
git add dist -f && git commit -m "<Deployment commit>"
```

The `-f` flag forces Git to add the `dist` directory even though it is excluded by `.gitignore`.

The deployment commit records the latest production build in the deployment branch.

### Step 5: Push the Build to GitHub Pages

```bash
git subtree push --prefix dist origin gh-pages
```

This command pushes the contents of the local `dist` directory to the root of the remote `gh-pages` branch.

GitHub Pages can then serve the updated website from that branch.

### Step 6: Return to the Main Branch

```bash
git checkout main
```

Switches back to the source-code branch so you can continue development.

**Important:** Follow the commands in the specified order. Always commit your source changes before switching branches and generating a deployment build.

---

## GitHub Pages Deployment via Script

The repository includes a `deploy-github-pages.bat` script to automate the GitHub Pages deployment workflow.

Before running the script:

- Make sure all source-code changes are committed on the `main` branch.
- Ensure the `gh-pages` branch has already been created.
- Confirm that the Git remote is configured as `origin`.

Run the batch file from the project directory:

```bash
deploy-github-pages.bat
```

The script automatically:

1. Switches to `gh-pages` and merges the latest `main` changes.
2. Generates a production build using `npm run build`.
3. Adds and commits the `dist` directory.
4. Pushes the build to the remote `gh-pages` branch using Git subtree.
5. Returns to the `main` branch.

**Note:** The script includes basic error checking and attempts to return to `main` if deployment fails. Resolve any Git errors or merge conflicts before running it again.
