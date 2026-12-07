
#!/bin/bash
 
# Linux Service Health Monitoring Script
 
echo "======================================"
echo "      SERVICE HEALTH MONITORING"
echo "======================================"
 
# List of services to monitor
services=("ssh" "apache2" "mysql")
 
# Check each service
for service in "${services[@]}"
do
    echo ""
    echo "Checking service: $service"
 
    # Check service status
    if systemctl is-active --quiet "$service"; then
        echo "STATUS: $service is RUNNING"
    else
        echo "STATUS: $service is NOT RUNNING"
    fi
done
 
echo ""
echo "======================================"
echo "       SERVICE CHECK COMPLETED"
echo "======================================"
