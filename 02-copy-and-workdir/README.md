# COPY and WORKDIR

## Concepts
- `WORKDIR`: Sets the working directory for any `RUN`, `CMD`, `ENTRYPOINT`, `COPY`, and `ADD` instructions that follow it in the `Dockerfile`. If it doesn't exist, it will be created.
- `COPY`: Copies files or directories from your host machine into the Docker image.

## Basic Use Case
The basic `Dockerfile.basic` simply sets the `WORKDIR`, copies all files (`.`), and installs dependencies.

**To Run:**
```bash
docker build -f Dockerfile.basic -t copy-workdir-basic .
docker run copy-workdir-basic
```

## Advanced Use Case: Layer Caching
In `Dockerfile.advanced`, we demonstrate how to properly order `COPY` commands to leverage Docker's build cache.
By copying `package.json` and running `npm install` *before* copying the rest of the source code (`index.js`), Docker can cache the `npm install` step. This means if you only change your application code (`index.js`), you don't have to wait for dependencies to redownload!

We also use `COPY --chown=node:node` to set proper ownership during the copy, rather than running a `RUN chown -R` command later.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t copy-workdir-advanced .
docker run copy-workdir-advanced
```
