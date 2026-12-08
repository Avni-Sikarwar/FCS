#!/bin/bash

# Linux Command-Line Operations Experiment
# Student: Avni Sikarwar
# Roll No: 2610990082
# Section: G9

echo "LINUX COMMAND-LINE EXPERIMENT"

# Step 1: Display current directory
echo "Current Working Directory:"
pwd

# Step 2: List files and directories
echo "Files and Directories:"
ls -l

# Step 3: Create a directory
mkdir -p LinuxPractice

# Step 4: Navigate into the directory
cd LinuxPractice || exit 1

# Step 5: Create files
touch file1.txt file2.txt

# Step 6: Write content into a file
echo "Welcome to Linux Command Line." > file1.txt
echo "Learning basic Linux commands." >> file1.txt

# Step 7: Display file contents
echo "File Contents:"
cat file1.txt

# Step 8: Display first lines
echo "Using head command:"
head -n 2 file1.txt

# Step 9: Display last lines
echo "Using tail command:"
tail -n 2 file1.txt

# Step 10: Copy a file
cp file1.txt file_copy.txt

# Step 11: Rename a file
mv file2.txt renamed_file.txt

# Step 12: List files
echo "Updated File List:"
ls -l

# Step 13: Display command help
echo "Command Help:"
ls --help

# Step 14: Display manual information
echo "Manual Information:"
man -P cat pwd | head -n 15

echo "Linux experiment completed successfully!"
