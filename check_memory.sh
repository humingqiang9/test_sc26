#!/bin/bash

# Script to check system memory usage and save to a randomly named .sh file

# Function to generate a random filename
generate_random_filename() {
    local random_name="memory_check_$(date +%s)_$RANDOM.sh"
    echo "$random_name"
}

# Get memory usage information
get_memory_info() {
    echo "#!/bin/bash"
    echo "# Memory usage information generated on $(date)"
    echo ""
    echo "# Memory usage summary:"
    free -h
    echo ""
    echo "# Detailed memory information:"
    cat /proc/meminfo
    echo ""
    echo "# Swap usage:"
    swapon --show
}

# Generate random filename
random_file=$(generate_random_filename)

# Get memory information and save to the random file
get_memory_info > "$random_file"

echo "Memory usage information saved to: $random_file"

# Make the generated file executable
chmod +x "$random_file"

# Display the content of the generated file
echo ""
echo "Content of $random_file:"
echo "========================"
cat "$random_file"