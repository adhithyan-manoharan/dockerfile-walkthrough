# ENV and LABEL

## Concepts
- `ENV`: Sets an environment variable that is available during the build phase (for subsequent instructions) and at runtime when the container starts.
- `LABEL`: Adds metadata to an image (e.g., version, description, maintainer). Labels do not affect the execution of the container but are useful for operations, orchestration, and tooling.

## Basic Use Case
The basic `Dockerfile.basic` demonstrates a static `ENV` variable and a simple static `LABEL`.

**To Run:**
```bash
docker build -f Dockerfile.basic -t env-label-basic .
docker inspect -f '{{json .Config.Labels}}' env-label-basic
docker run env-label-basic
```

## Advanced Use Case: Dynamic Variables and `$PATH`
In `Dockerfile.advanced`, we demonstrate:
1. Dynamically updating the `$PATH` environment variable so that custom scripts can be run globally without specifying their full absolute path.
2. Using build arguments (`ARG`) to pass dynamic values (like a Git commit hash) into `LABEL`s.

**To Run:**
```bash
# Build the image, passing a simulated git commit hash
docker build -f Dockerfile.advanced --build-arg GIT_COMMIT=a1b2c3d4 -t env-label-advanced .

# Verify the label is present on the image
docker inspect -f '{{json .Config.Labels}}' env-label-advanced

# Run the container. Notice how 'myscript' works directly because of the modified PATH
docker run env-label-advanced
```
