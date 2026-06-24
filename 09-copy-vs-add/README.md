# COPY vs ADD

## Concepts
- `COPY`: Just copies local files or directories from your host machine into the container. **Use this 99% of the time.**
- `ADD`: Does the same as `COPY`, but it has two extra superpowers:
  1. It can automatically extract local `.tar`, `.gzip`, `.bzip2`, etc. archives into the container.
  2. It can download files directly from a URL into the container.

## Basic Use Case
`Dockerfile.basic` demonstrates the difference between `COPY` and `ADD` when dealing with a local archive.

**To Run:**
```bash
# Create a dummy tar archive locally
mkdir dummy_files && echo "hello" > dummy_files/hello.txt && tar -cvf local_archive.tar dummy_files

docker build -f Dockerfile.basic -t copy-add-basic .
docker run copy-add-basic
```

## Advanced Use Case: Best Practices & `curl` vs `ADD`
`Dockerfile.advanced` demonstrates using `ADD` for a remote URL. 
While `ADD url` seems convenient, it's generally considered an anti-pattern. If you use `ADD` to download a file, you'll likely need another `RUN` step to extract it and maybe delete the downloaded archive. This creates multiple image layers and bloats the image size.

**Best Practice:**
Use `RUN curl ... | tar ...` instead of `ADD` for remote files. This downloads, extracts, and cleans up the archive all within a single image layer. `Dockerfile.advanced` demonstrates this as well.

**To Run:**
```bash
docker build -f Dockerfile.advanced -t copy-add-advanced .
docker run copy-add-advanced
```
