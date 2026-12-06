# Base OS Environment (Lightweight Linux)
FROM alpine:latest

# Set Working Directory
WORKDIR /app/sys_monitor

# Copy Midterm Diagnostic Scripts and Execution Suite
COPY ./scripts /app/sys_monitor/scripts

# Install Essential Diagnostics Utilities
RUN apk add --no-cache bash iputils procps

# Ensure all scripts have permission to execute
RUN chmod +x /app/sys_monitor/scripts/*.sh

# Launch Tool Suite Interface on Startup
CMD ["/bin/bash", "/app/sys_monitor/scripts/sys_admin.sh"]
