
#!/bin/bash

echo "========================================"
echo " LINUX MEMORY MANAGEMENT EXPERIMENT"
echo "========================================"

# 1. Display memory overview
echo -e "\n1. MEMORY OVERVIEW"
free

# 2. Display memory in human-readable format
echo -e "\n2. MEMORY IN HUMAN READABLE FORMAT"
free -h

# 3. Display memory in bytes
echo -e "\n3. MEMORY IN BYTES"
free -b

# 4. Display memory in megabytes
echo -e "\n4. MEMORY IN MEGABYTES"
free -m

# 5. Display memory usage periodically
echo -e "\n5. MEMORY USAGE (3 INTERVALS)"
free -h -s 1 -c 3

# 6. Virtual memory statistics
echo -e "\n6. VMSTAT OUTPUT"
vmstat

# 7. Virtual memory statistics every second
echo -e "\n7. VMSTAT (3 UPDATES)"
vmstat 1 3

# 8. Display process memory information
echo -e "\n8. PROCESS MEMORY INFORMATION"
ps aux --sort=-%mem | head -n 10

# 9. Display detailed memory information
echo -e "\n9. SYSTEM MEMORY INFORMATION"
head -n 20 /proc/meminfo

# 10. Display process status
echo -e "\n10. CURRENT PROCESS INFORMATION"
ps -p $$ -o pid,ppid,%mem,rss,vsz,comm

echo -e "\n========================================"
echo " EXPERIMENT COMPLETED SUCCESSFULLY"
echo "========================================"
