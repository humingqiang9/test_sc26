# Use an official base image
FROM ubuntu:20.04

# Create and configure a volume
VOLUME ["/app/data"]

# Set working directory
WORKDIR /app

# Example: Create the directory that will be used as volume
RUN mkdir -p /app/data

# Default command
CMD ["bash"]