Avni Sikarwar | 2610990082 | G9

echo "1. CPU and Running Processes"
top -b -n 1 | head -n 12

echo "2. Memory Usage"
free -h

echo "3. Virtual Memory Statistics"
vmstat 1 2

echo "4. Disk Usage"
df -h

echo "5. Disk Activity"
if command -v iostat >/dev/null 2>&1; then
    iostat
else
    echo "Install sysstat to use iostat."
fi

echo "6. Process Information"
ps aux | head -n 10

echo "Monitoring Completed!"
