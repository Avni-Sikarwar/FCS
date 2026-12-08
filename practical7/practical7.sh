
#!/bin/bash

echo "======================================"
echo "       GIT VERSION CONTROL EXPERIMENT"
echo "======================================"

# Configure Git user
git config --global user.name "Avni Sikarwar"
git config --global user.email "avni@example.com"

# Create experiment directory
mkdir -p Git_Experiment
cd Git_Experiment || exit 1

# 1. Initialize repository
echo -e "\n1. INITIALIZING GIT REPOSITORY"
git init

# 2. Create a sample file
echo -e "\n2. CREATING A FILE"
echo "Welcome to Git Version Control" > sample.txt

# 3. Check repository status
echo -e "\n3. CHECKING STATUS"
git status

# 4. Stage the file
echo -e "\n4. STAGING THE FILE"
git add sample.txt

# 5. Check staged changes
echo -e "\n5. CHECKING STATUS AFTER STAGING"
git status

# 6. Commit changes
echo -e "\n6. COMMITTING CHANGES"
git commit -m "Initial commit"

# 7. Modify the file
echo "Git helps track changes in files." >> sample.txt

# 8. Stage modified file
echo -e "\n7. STAGING MODIFIED FILE"
git add sample.txt

# 9. Commit modifications
echo -e "\n8. COMMITTING MODIFICATIONS"
git commit -m "Updated sample file"

# 10. View commit history
echo -e "\n9. VIEWING COMMIT HISTORY"
git log --oneline

# 11. Display repository status
echo -e "\n10. FINAL REPOSITORY STATUS"
git status

echo -e "\n======================================"
echo "       EXPERIMENT COMPLETED"
echo "======================================"

echo "Repository location: $(pwd)"
