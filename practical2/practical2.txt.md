#!/bin/bash

# Experiment: Basic Commands of Linux OS
# Student   : Avni Sikarwar (Roll No: 2610990082, Section: G9)

echo "=== 1. NAVIGATION COMMANDS (cd, ls) ==="

# Create a temporary workspace directory for safe demonstration
mkdir -p ~/linux_lab_demo/subdir
cd ~/linux_lab_demo || exit
echo "Current Working Directory: $(pwd)"

# Create sample files
echo -e "Line 1: Welcome to Linux\n\nLine 3: Basic Commands Lab\nLine 4: End of file" > sample.txt
touch .hidden_file.txt

echo -e "\n-> Listing all files with details and human-readable sizes (ls -lah):"
ls -lah

echo -e "\n-> Navigating to subdirectory and back (cd):"
cd subdir && echo "Moved to: $(pwd)"
cd - > /dev/null && echo "Returned to: $(pwd)"

echo -e "\n=== 2. VIEWING COMMANDS (cat, less) ==="
echo "-> Viewing sample.txt with line numbers and squeezed blank lines (cat -ns):"
cat -ns sample.txt

echo -e "\n-> Note: 'less -N sample.txt' opens an interactive viewer (press 'q' to exit)."
# Uncomment the line below to run less interactively:
# less -N sample.txt

echo -e "\n=== 3. FILE MANIPULATION COMMANDS (cp, mv, rm) ==="
echo "-> Copying sample.txt to backup.txt (cp -v):"
cp -v sample.txt backup.txt

echo "-> Moving/Renaming backup.txt into subdir/renamed.txt (mv -v):"
mv -v backup.txt subdir/renamed.txt

echo "-> Recursive directory listing to verify copy and move (ls -R):"
ls -R

echo "-> Removing subdir/renamed.txt verbosely (rm -v):"
rm -v subdir/renamed.txt

echo -e "\n=== 4. COMMAND INFORMATION UTILITIES (whereis, whatis) ==="
echo "-> Locating binary and man pages for 'ls' (whereis):"
whereis ls
echo "-> Locating only binary for 'cp' (whereis -b):"
whereis -b cp

echo -e "\n-> Displaying one-line descriptions (whatis):"
whatis ls cp mv rm cat less

echo -e "\n=== CLEANUP ==="
cd ~ || exit
rm -rfv ~/linux_lab_demo
echo "Demo completed and temporary workspace cleaned up."