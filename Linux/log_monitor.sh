
#!/bin/bash
 
# Log Monitoring Script
 
LOG_FILE="/var/log/syslog"
 
echo "===================================="
echo "         LOG MONITORING"
echo "===================================="
 
# Check whether the log file exists
if [ -f "$LOG_FILE" ]; then
 
    echo "Log file found: $LOG_FILE"
 
    echo ""
    echo "Checking for ERROR messages..."
 
    # Search for ERROR messages
    grep -i "error" "$LOG_FILE"
 
    # Check whether errors were found
    if [ $? -eq 0 ]; then
        echo ""
        echo "Error messages found!"
    else
        echo ""
        echo "No error messages found."
    fi
 
else
    echo "Log file does not exist: $LOG_FILE"
fi
 
echo ""
echo "Log monitoring completed."

