#!/bin/bash

# Generate a random filename
random_name=$(mktemp --suffix=.sh)

# Run the memory check script and save output to the random named file
echo "#!/bin/bash" > "$random_name"
echo "# Memory usage report generated on $(date)" >> "$random_name"
echo "" >> "$random_name"
echo "echo 'Memory Usage Information:'" >> "$random_name"
echo "echo '========================='" >> "$random_name"
echo "free -h" >> "$random_name"
echo "echo ''" >> "$random_name"
echo "echo 'Detailed Memory Information:'" >> "$random_name"
echo "echo '============================'" >> "$random_name"
echo "cat /proc/meminfo" >> "$random_name"
echo "echo ''" >> "$random_name"
echo "echo 'Memory Usage by Process (Top 10):'" >> "$random_name"
echo "echo '================================='" >> "$random_name"
echo "ps aux --sort=-%mem | head -11" >> "$random_name"

# Make the random file executable
chmod +x "$random_name"

echo "Memory check script saved to: $random_name"