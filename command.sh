# command.sh

# --- INSTALLATION (manual) ---
# Install Node.js from https://nodejs.org (LTS)
# Install Git from https://git-scm.com/downloads
# Install GitHub CLI from https://cli.github.com/

# --- PROJECT SETUP ---
mkdir react-logo-update
cd react-logo-update

# Create React app
npx create-react-app my-app
cd my-app

# Initialize Git
git init
git add .
git commit -m "Initial commit"

# Create GitHub repo
gh auth login
gh repo create react-logo-update --public --source=. --remote=origin
git branch -M master
git push -u origin master

# Create update_logo branch
git checkout -b update_logo

# Update src/App.js (replace logo and link manually)

# Commit and push changes
git add .
git commit -m "Update logo and link"
git push -u origin update_logo

# Create PR
gh pr create --base master --head update_logo --title "Update logo and link" --body "Replaced React logo and link with Propeller Aero logo and DirtMate link."

# Merge PR
gh pr merge --merge

# REPO_URL https://github.com/rowryNninah/react-logo-update-rorisang
