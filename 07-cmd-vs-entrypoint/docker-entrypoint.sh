#!/bin/sh
set -e

# This is a common pattern in official Docker images (e.g., Postgres, Redis)

echo "--- Entrypoint Script Initialization ---"
echo "Setting up necessary environment or files..."
# You could do things here like:
# - Wait for a database to be ready
# - Generate a config file from environment variables
# - Fix permissions on a volume mount

# Check if the first argument starts with a hyphen (like -f or --help)
# If it does, we assume the user wants to pass flags to the default command (node app.js)
if [ "${1#-}" != "$1" ]; then
    set -- node app.js "$@"
fi

# Check if the first argument is "node"
# If it is, we execute it
if [ "$1" = 'node' ]; then
    echo "Starting application..."
    # 'exec' replaces the current shell process with the new process, 
    # ensuring it receives OS signals properly (like SIGTERM for graceful shutdown).
    exec "$@"
fi

# If it's some other command (like 'sh' or 'bash'), just run it!
echo "Running custom user command..."
exec "$@"
