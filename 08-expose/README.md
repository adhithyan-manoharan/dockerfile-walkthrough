# EXPOSE

## Concepts
- `EXPOSE`: Functions as documentation. It informs Docker that the container listens on the specified network ports at runtime. 
- **Important:** `EXPOSE` does **not** actually publish the port to the host machine. You still need to use `-p <host_port>:<container_port>` with `docker run` to access it.

## Basic Use Case
`Dockerfile.basic` documents that Nginx listens on port 80.

**To Run:**
```bash
docker build -f Dockerfile.basic -t expose-basic .
# We must publish it manually
docker run -d --name my-nginx -p 8080:80 expose-basic
```

## Advanced Use Case: Protocol specification and `-P`
In `Dockerfile.advanced`, you can specify whether the port uses `tcp` or `udp` (defaults to `tcp`).

Additionally, while `EXPOSE` doesn't automatically publish ports, if you run a container with the `-P` (capital P) flag, Docker will look at all the `EXPOSE` instructions and automatically bind them to random high ports (between 32768 and 61000) on your host machine. This is useful for quickly testing multiple containers without port conflicts.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t expose-advanced .

# Run with specific port mapping (-p)
docker run -d --name specific-ports -p 8080:80 -p 8443:443 expose-advanced
# Check the mapped ports
docker port specific-ports

# Run with random port mapping (-P)
docker run -d --name random-ports -P expose-advanced
# Check which random host ports were assigned to the container's exposed ports
docker port random-ports
```
