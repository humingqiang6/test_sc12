#!/bin/bash

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Write the memory checking script to the randomly named file
cat > "$random_filename" << 'EOF'
#!/bin/bash

echo "Memory Usage Information:"
echo "========================="

# Display memory usage in a human-readable format
free -h

echo ""
echo "Detailed Memory Information:"
echo "-----------------------------"
# Get more detailed memory information
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"
# Calculate and display memory usage percentage (with fallback if bc is not available)
if command -v bc >/dev/null 2>&1; then
    total_mem=$(free | grep Mem | awk '{print $2}')
    used_mem=$(free | grep Mem | awk '{print $3}')
    mem_percentage=$(echo "scale=2; $used_mem * 100 / $total_mem" | bc)
    echo "Memory Usage: $mem_percentage%"
else
    # Fallback calculation using bash arithmetic if bc is not available
    total_mem=$(free | grep Mem | awk '{print $2}')
    used_mem=$(free | grep Mem | awk '{print $3}')
    if [ "$total_mem" -ne 0 ]; then
        mem_percentage=$(( used_mem * 100 / total_mem ))
        echo "Memory Usage: ${mem_percentage}%"
    else
        echo "Memory Usage: Unable to calculate"
    fi
fi

echo ""
echo "Top 5 processes by memory usage:"
echo "--------------------------------"
# Show top 5 processes by memory usage
ps aux --sort=-%mem | head -6
EOF

# Make the randomly named script executable
chmod +x "$random_filename"

echo "Memory checking script created: $random_filename"
echo "To run the script, execute: bash $random_filename"