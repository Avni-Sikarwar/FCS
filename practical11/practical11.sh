#!/bin/bash

# Student: Avni Sikarwar
# Roll No: 2610990082
# Section: G9

echo "======================================"
echo " CLOUD VIRTUAL MACHINE EXPERIMENT"
echo "======================================"

# Step 1: Display system information
echo ""
echo "STEP 1: System Information"
uname -a
hostname
date

# Step 2: Display current directory
echo ""
echo "STEP 2: Current Working Directory"
pwd

# Step 3: List files and directories
echo ""
echo "STEP 3: List Directory Contents"
ls -la

# Step 4: Create a practice directory
echo ""
echo "STEP 4: Create Directory"
mkdir -p VMPractice
cd VMPractice || exit 1

# Step 5: Create sample files
echo ""
echo "STEP 5: Create Files"
touch file1.txt file2.txt

# Step 6: Write content into a file
echo "Welcome to Cloud Virtual Machine." > file1.txt
echo "Performing basic Linux operations." >> file1.txt

# Step 7: Display file contents
echo ""
echo "STEP 6: Display File Contents"
cat file1.txt

# Step 8: Copy a file
echo ""
echo "STEP 7: Copy File"
cp file1.txt file_copy.txt

# Step 9: Rename a file
echo ""
echo "STEP 8: Rename File"
mv file2.txt renamed_file.txt

# Step 10: List updated files
echo ""
echo "STEP 9: Updated Directory Contents"
ls -l

# Step 11: Display disk usage
echo ""
echo "STEP 10: Disk Usage"
df -h

# Step 12: Display memory information
echo ""
echo "STEP 11: Memory Information"
free -h

# Step 13: Display final file contents
echo ""
echo "STEP 12: Final File Verification"
cat file_copy.txt

echo ""
echo "Cloud VM experiment completed successfully!"
