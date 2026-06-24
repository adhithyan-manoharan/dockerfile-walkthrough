# USER

## Concepts
- `USER`: By default, Docker containers run as the `root` user. The `USER` instruction sets the user name or UID to use when running the image and for any `RUN`, `CMD`, and `ENTRYPOINT` instructions that follow it. Running as a non-root user is a critical security best practice.

## Basic Use Case
The basic `Dockerfile.basic` shows how to create a simple user and switch to it.

**To Run:**
```bash
docker build -f Dockerfile.basic -t user-basic .
docker run user-basic
```

## Advanced Use Case: Fixed UID/GID for Volume Mounting
A common problem when developing locally with Docker is that if you run a container as root and it writes files to a mounted host volume, those files will be owned by root on your host machine!

To fix this, we can explicitly define a user and group with a specific `UID` and `GID`. `Dockerfile.advanced` shows how to create a user and assign them specific IDs, and how to use `chown` when creating directories so the user actually has permission to write to them.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t user-advanced .

# Run the container. It will output the user info.
docker run user-advanced

# To test volume permissions (Linux/macOS):
# Create a folder locally
mkdir test_vol
# Run the container and mount the volume
docker run -v $(pwd)/test_vol:/app/data user-advanced touch /app/data/testfile.txt
# Check the permissions of the file created on your host
ls -l test_vol/
```
