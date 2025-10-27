import random
import string

# Define the MATLAB function content
matlab_function = """function result = calculate_mean(arr)
    % This function calculates the mean of an input array
    if isempty(arr)
        result = NaN; % Return NaN for empty arrays
    else
        result = sum(arr) / length(arr);
    end
end"""

# Generate a random filename with a random string
random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=8))
random_filename = f"mean_func_{random_string}.m"

# Save the function to the file with random name
with open(random_filename, 'w') as f:
    f.write(matlab_function)

print(f"MATLAB function saved to file: {random_filename}")