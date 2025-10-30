import psutil
import random
import string

# Get list of processes
processes = psutil.process_iter()

# Generate random filename
random_filename = "processes_" + ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + ".txt"

# Write process information to file
with open(random_filename, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            # Get process information
            pid = process.pid
            name = process.name()
            status = process.status()
            f.write(f"PID: {pid}, Name: {name}, Status: {status}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied, psutil.ZombieProcess):
            # Handle cases where process information is not accessible
            pass

print(f"Process list saved to {random_filename}")