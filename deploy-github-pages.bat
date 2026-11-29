@echo off
setlocal

REM Run this script from the repository directory.
pushd "%~dp0"

echo.
echo === GitHub Pages deployment ===
echo.

REM Confirm that the current branch is main.
for /f "delims=" %%B in ('git branch --show-current') do set "CURRENT_BRANCH=%%B"
if not "%CURRENT_BRANCH%"=="main" (
    echo ERROR: You must start this script from the main branch.
    echo Current branch: %CURRENT_BRANCH%
    goto :fail
)

REM Ensure all source changes have already been committed.
git status --short
git diff --quiet
if errorlevel 1 (
    echo.
    echo ERROR: You have uncommitted changes. Commit them on main first.
    goto :fail
)
git diff --cached --quiet
if errorlevel 1 (
    echo.
    echo ERROR: You have staged changes. Commit them on main first.
    goto :fail
)

REM Confirm that the deployment branch already exists.
git show-ref --verify --quiet refs/heads/gh-pages
if errorlevel 1 (
    echo.
    echo ERROR: The local gh-pages branch does not exist.
    echo Create it first using: git branch gh-pages
    goto :fail
)

echo.
echo [1/6] Switching to gh-pages and merging main...
git checkout gh-pages
if errorlevel 1 goto :fail
git merge main --no-edit
if errorlevel 1 goto :return_to_main

echo.
echo [2/6] Generating the production build...
call npm run build
if errorlevel 1 goto :return_to_main

echo.
echo [3/6] Staging the dist directory...
git add dist -f
if errorlevel 1 goto :return_to_main

echo.
echo [4/6] Committing the build...
git diff --cached --quiet
if errorlevel 1 (
    git commit -m "Deploy build"
    if errorlevel 1 goto :return_to_main
) else (
    echo No build changes to commit.
)

echo.
echo [5/6] Pushing the dist directory to GitHub Pages...
git subtree push --prefix dist origin gh-pages
if errorlevel 1 goto :return_to_main

echo.
echo [6/6] Returning to main...
git checkout main
if errorlevel 1 goto :fail

echo.
echo SUCCESS: GitHub Pages deployment completed.
goto :done

:return_to_main
echo.
echo ERROR: Deployment stopped because a command failed.
echo Attempting to return to main...
git checkout main
if errorlevel 1 (
    echo Could not return to main automatically.
    echo Resolve any merge conflicts or other Git issues, then switch branches manually.
)
goto :fail

:fail
echo.
echo Deployment did not complete. Review the messages above before trying again.
popd
pause
exit /b 1

:done
popd
pause
exit /b 0
