# CMD vs ENTRYPOINT

## Concepts
Both instructions define what command runs when a container starts, but they behave differently.
- `ENTRYPOINT`: Sets the primary executable for the container. It is harder to override (requires `--entrypoint` flag).
- `CMD`: Provides default arguments to `ENTRYPOINT`. If no `ENTRYPOINT` is defined, `CMD` acts as the command itself, but it can be easily overridden by appending arguments to `docker run`.

**Exec Form vs Shell Form:**
- **Exec Form:** `CMD ["executable","param1","param2"]` (Preferred). Does not invoke a command shell, meaning signal handling works properly.
- **Shell Form:** `CMD command param1 param2`. Invokes `/bin/sh -c`, which can cause issues with signal handling.

## Basic Use Case
`Dockerfile.basic` uses `ENTRYPOINT` to set `ping -c 3` as the executable, and `CMD` to provide `localhost` as the default argument.

**To Run:**
```bash
docker build -f Dockerfile.basic -t cmd-entrypoint-basic .

# Run with default argument
docker run cmd-entrypoint-basic

# Run with overridden argument
docker run cmd-entrypoint-basic google.com
```

## Advanced Use Case: The Wrapper Script Pattern
A very common pattern for complex applications is to use a `docker-entrypoint.sh` script as the `ENTRYPOINT`, and pass the main command via `CMD`. `Dockerfile.advanced` implements this.

The entrypoint script can initialize a database, fix permissions, or check if the user passed a custom command (like `bash`), and execute that instead of the main app.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t entrypoint-advanced .

# Run with defaults (prints config, then runs node)
docker run entrypoint-advanced

# Override CMD (prints config, then runs sh instead of node)
docker run entrypoint-advanced sh
```
