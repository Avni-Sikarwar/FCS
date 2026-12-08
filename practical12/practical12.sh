# Student: Avni Sikarwar
# Roll No: 2610990082
# Section: G9

# Step 1: Display operating system information
echo ""
echo "STEP 1: Operating System Information"
uname -a
cat /etc/os-release

# Step 2: Display hostname
echo ""
echo "STEP 2: Hostname"
hostname

# Step 3: Check CPU information
echo ""
echo "STEP 3: CPU Information"
lscpu | head -n 12

# Step 4: Check memory information
echo ""
echo "STEP 4: Memory Information"
free -h

# Step 5: Check disk information
echo ""
echo "STEP 5: Disk Usage"
df -h

# Step 6: Check virtualization information
echo ""
echo "STEP 6: Virtualization Information"

if command -v systemd-detect-virt >/dev/null 2>&1; then
    systemd-detect-virt
else
    echo "Virtualization detection utility not available."
fi

# Step 7: Create a practice directory
echo ""
echo "STEP 7: Create Directory"
mkdir -p VirtualMachinePractice
cd VirtualMachinePractice || exit 1

# Step 8: Create a sample file
echo ""
echo "STEP 8: Create Sample File"
touch sample.txt

# Step 9: Write content into file
echo "Welcome to Virtualization Experiment." > sample.txt
echo "This file is created inside a virtual machine." >> sample.txt

# Step 10: Display file contents
echo ""
echo "STEP 9: Display File Contents"
cat sample.txt

# Step 11: List files
echo ""
echo "STEP 10: List Directory Contents"
ls -l

echo ""
echo "Virtualization experiment completed successfully!"
