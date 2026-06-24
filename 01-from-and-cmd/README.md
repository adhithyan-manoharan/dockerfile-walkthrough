# FROM and CMD

## Concepts
- `FROM`: Defines the base image to start building from. It is typically the first instruction.
- `CMD`: Provides the default command to execute when a container starts. It can be easily overridden by passing arguments to `docker run`.

## Basic Use Case
The basic `Dockerfile.basic` starts from a simple Alpine Linux image and prints a message.

**To Run:**
```bash
docker build -f Dockerfile.basic -t from-cmd-basic .
docker run from-cmd-basic
```

## Advanced Use Case: Multi-Stage Builds
In `Dockerfile.advanced`, we use multiple `FROM` instructions. 
1. The first stage (`builder`) uses a heavy Golang image to compile the application.
2. The second stage (`production`) uses a tiny, completely empty `scratch` image. We copy the compiled binary from the builder stage into the scratch image.

This results in a final image that is only a few megabytes instead of hundreds of megabytes, drastically improving security and deployment speed.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t from-cmd-advanced .
docker run from-cmd-advanced
```
