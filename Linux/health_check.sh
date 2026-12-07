#!/bin/bash
echo "          LINUX HEALTH CHECK"
 
# 1. HOSTNAME
echo ""
echo "1. HOSTNAME"
echo "------------------------------------------"
hostname
 
# 2. OS VERSION
echo ""
echo "2. OPERATING SYSTEM VERSION"
echo "------------------------------------------"
grep PRETTY_NAME /etc/os-release | cut -d '"' -f 2
 
# 3. KERNEL VERSION
echo ""
echo "3. KERNEL VERSION"
echo "------------------------------------------"
uname -r
 
# 4. CPU USAGE
echo ""
echo "4. CPU USAGE"
echo "------------------------------------------"
top -bn1 | grep "%Cpu" | head -n 1
 
# 5. MEMORY USAGE
echo ""
echo "5. MEMORY USAGE"
echo "------------------------------------------"
free -h
 
# 6. DISK USAGE
echo ""
echo "6. DISK USAGE"
echo "------------------------------------------"
df -h
 
# 7. TOP 5 PROCESSES
echo ""
echo "7. TOP 5 PROCESSES BY CPU USAGE"
echo "------------------------------------------"
ps aux --sort=-%cpu | head -n 6
 
# 8. MOUNTED FILESYSTEMS
echo ""
echo "8. MOUNTED FILESYSTEMS"
echo "------------------------------------------"
findmnt
 
# 9. IP ADDRESS
echo ""
echo "9. IP ADDRESS"
echo "------------------------------------------"
hostname -I
 
# 10. SYSTEM UPTIME
echo ""
echo "10. SYSTEM UPTIME"
echo "------------------------------------------"
uptime
echo ""
echo "       HEALTH CHECK COMPLETED"
echo
