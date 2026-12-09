#!/bin/bash
 
# ==========================================
# LINUX SYSTEM HEALTH CHECK
# ==========================================
 
# 1. DEFAULT VALUES
PROCESS_COUNT=5
DISK_PATH=""
NETWORK_INTERFACE=""
OUTPUT_FILE=""
VERBOSE=false
 
# 2. HELP FUNCTION
show_help() {
    echo "=========================================="
    echo "       LINUX SYSTEM HEALTH CHECK"
    echo "=========================================="
    echo "Usage: $0 [OPTIONS]"
    echo ""
    echo "Options:"
    echo "  -h          Display help"
    echo "  -p NUMBER   Number of CPU processes (default: 5)"
    echo "  -d PATH     Specify disk path"
    echo "  -i NAME     Specify network interface"
    echo "  -o FILE     Save report to a file"
    echo "  -v          Show additional details"
    echo ""
    echo "Examples:"
    echo "  $0"
    echo "  $0 -p 10"
    echo "  $0 -d /home"
    echo "  $0 -i eth0"
    echo "  $0 -p 10 -d /home -i eth0 -o report.txt -v"
    echo "=========================================="
}
 
# 3. READ COMMAND-LINE FLAGS
while getopts ":hp:d:i:o:v" opt; do
 
    case "$opt" in
 
        h)
            show_help
            exit 0
            ;;
 
        p)
            if [[ "$OPTARG" =~ ^[1-9][0-9]{0,2}$ ]] && (( OPTARG <= 100 )); then
                PROCESS_COUNT="$OPTARG"
            else
                echo "Error: -p must be a number between 1 and 100."
                exit 1
            fi
            ;;
 
        d)
            if [[ -e "$OPTARG" ]]; then
                DISK_PATH="$OPTARG"
            else
                echo "Error: Disk path does not exist: $OPTARG"
                exit 1
            fi
            ;;
 
        i)
            if ip link show dev "$OPTARG" >/dev/null 2>&1; then
                NETWORK_INTERFACE="$OPTARG"
            else
                echo "Error: Network interface not found: $OPTARG"
                exit 1
            fi
            ;;
 
        o)
            OUTPUT_FILE="$OPTARG"
            ;;
 
        v)
            VERBOSE=true
            ;;
 
        :)
            echo "Error: Option -$OPTARG requires a value."
            show_help
            exit 1
            ;;
 
        \?)
            echo "Error: Invalid option -$OPTARG"
            show_help
            exit 1
            ;;
 
    esac
 
done
 
# 4. CHECK OUTPUT FILE
if [[ -n "$OUTPUT_FILE" ]]; then
    if ! touch "$OUTPUT_FILE"; then
        echo "Error: Cannot write to $OUTPUT_FILE"
        exit 1
    fi
 
    exec > >(tee "$OUTPUT_FILE") 2>&1
fi
 
# ==========================================
# LINUX HEALTH CHECKS
# ==========================================
 
echo "=========================================="
echo "          LINUX HEALTH CHECK"
echo "=========================================="
 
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
 
if [[ "$VERBOSE" == true ]]; then
    echo ""
    echo "ADDITIONAL CPU DETAILS"
    lscpu
fi
 
# 5. MEMORY USAGE
echo ""
echo "5. MEMORY USAGE"
echo "------------------------------------------"
free -h
 
# 6. DISK USAGE
echo ""
echo "6. DISK USAGE"
echo "------------------------------------------"
 
if [[ -n "$DISK_PATH" ]]; then
    df -h "$DISK_PATH"
else
    df -h
fi
 
# 7. TOP CPU-CONSUMING PROCESSES
echo ""
echo "7. TOP $PROCESS_COUNT PROCESSES BY CPU USAGE"
echo "------------------------------------------"
ps aux --sort=-%cpu | head -n "$((PROCESS_COUNT + 1))"
 
# 8. MOUNTED FILESYSTEMS
echo ""
echo "8. MOUNTED FILESYSTEMS"
echo "------------------------------------------"
findmnt
 
# 9. IP ADDRESS
echo ""
echo "9. IP ADDRESS"
echo "------------------------------------------"
 
if [[ -n "$NETWORK_INTERFACE" ]]; then
    ip addr show dev "$NETWORK_INTERFACE"
else
    ip addr
fi
 
if [[ "$VERBOSE" == true ]]; then
    echo ""
    echo "ADDITIONAL NETWORK DETAILS"
    ip -s link
fi
 
# 10. SYSTEM UPTIME
echo ""
echo "10. SYSTEM UPTIME"
echo "------------------------------------------"
uptime
 
# ==========================================
echo ""
echo "=========================================="
echo "       HEALTH CHECK COMPLETED"
echo "=========================================="
