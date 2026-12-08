# Student: Avni Sikarwar
# Roll No: 2610990082
# Section: G9

echo "GITHUB REPOSITORY MANAGEMENT EXPERIMENT"

# Step 1: Check Git version
git --version

# Step 2: Create project directory
mkdir -p GitHubPractice
cd GitHubPractice || exit 1

# Step 3: Initialize local repository
git init

# Step 4: Configure Git identity
# Replace with your own details if not configured.
# git config --global user.name "Your Name"
# git config --global user.email "your@email.com"

# Step 5: Create a sample file
echo "Welcome to GitHub Repository Management." > sample.txt

# Step 6: Check repository status
git status

# Step 7: Stage the file
git add .

# Step 8: Commit changes
git commit -m "Initial local commit"

# Step 9: Rename branch to main
git branch -M main

# Step 10: Connect to GitHub
# Replace the URL with your actual GitHub repository URL.
# Example: https://github.com/USERNAME/REPOSITORY.git

echo "Add your GitHub remote URL using:"
echo "git remote add origin YOUR_REPOSITORY_URL"

# Step 11: Verify remote connection
echo "Check remote repository using:"
echo "git remote -v"

# Step 12: Push local repository to GitHub
echo "Upload changes using:"
echo "git push -u origin main"

# Step 13: Pull remote changes
echo "Download remote changes using:"
echo "git pull origin main"

# Step 14: Clone a remote repository
echo "Clone a repository using:"
echo "git clone YOUR_REPOSITORY_URL"

echo "GitHub experiment demonstration completed!"
