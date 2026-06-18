#==========================================

# System_info.sh _ Display System Information
# Author:  Alisa |Project: SysAdmin Toolkit

#==========================================

echo "========================"
echo "System Information Report"
echo "======================="
echo ""

echo "HostName: $(hostname)"
echo "Date: $(date)"
echo "uptime: $(uptime -p)"
echo ""

echo "---Disk Usage---"
df -h /
echo ""

echo "---Memory Usage---"
free -h
echo ""
echo " ---Top 5 Proccesses (CPU) ---"
ps aux --sort=-%cpu | head -6
echo ""

echo "Report Generated Successfully"
