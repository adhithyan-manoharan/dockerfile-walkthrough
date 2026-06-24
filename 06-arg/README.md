# ARG

## Concepts
- `ARG`: Defines a variable that users can pass at build-time to the builder using `docker build --build-arg <varname>=<value>`. Unlike `ENV`, `ARG` variables are NOT available when a container is running.

## Basic Use Case
The basic `Dockerfile.basic` sets an `ARG` with a default value and uses it in a `RUN` command.

**To Run:**
```bash
docker build -f Dockerfile.basic -t arg-basic .
docker build -f Dockerfile.basic --build-arg BUILD_VERSION=2.5 -t arg-basic-v2 .
docker run arg-basic-v2
```

## Advanced Use Case: Scoping and Conditional Installations
There are two tricky things about `ARG` demonstrated in `Dockerfile.advanced`:
1. **Scoping**: An `ARG` defined *before* the `FROM` instruction is ONLY available to the `FROM` instruction itself. If you want to use it later in the build, you must declare it *again* after the `FROM`.
2. **Conditional Logic**: You can use `ARG` inside a `RUN` instruction to execute conditional shell logic (e.g., installing different packages based on an environment argument).

**To Run:**
```bash
# Build with default args (Development mode)
docker build -f Dockerfile.advanced -t arg-advanced-dev .
docker run arg-advanced-dev

# Build for Production mode
docker build -f Dockerfile.advanced --build-arg ENVIRONMENT=production -t arg-advanced-prod .
docker run arg-advanced-prod

# Change the base image version
docker build -f Dockerfile.advanced --build-arg ALPINE_VERSION=3.17 -t arg-advanced-old .
```
