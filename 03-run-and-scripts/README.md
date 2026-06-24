# RUN and Scripts

## Concepts
- `RUN`: Executes commands in a new layer on top of the current image and commits the results. The resulting committed image is used for the next step in the `Dockerfile`.

## Basic Use Case
The basic `Dockerfile.basic` demonstrates a simple `RUN` command to update packages and install `curl`.

**To Run:**
```bash
docker build -f Dockerfile.basic -t run-scripts-basic .
docker run run-scripts-basic
```

## Advanced Use Case: BuildKit Mounts (`--mount`)
Docker BuildKit introduces advanced features for the `RUN` instruction. `Dockerfile.advanced` uses `RUN --mount=type=cache`, which allows a build container to cache directories for compilers and package managers across multiple builds. 

In this example, we cache the `apt` package lists and downloaded archives. If you build this image, add another package to the `RUN` command, and build again, it won't have to re-download the package indices from the internet!

We also demonstrate safe scripting practices inside `RUN` by using `set -e`.

**To Run:**
```bash
DOCKER_BUILDKIT=1 docker build -f Dockerfile.advanced -t run-scripts-advanced .
docker run run-scripts-advanced
```
