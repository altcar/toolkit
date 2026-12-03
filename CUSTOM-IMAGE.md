# Use a custom-built Overleaf CE image with this toolkit

The image built from the fork at https://github.com/altcar/overleaf is published to GHCR:

```
ghcr.io/altcar/overleaf:main
ghcr.io/altcar/overleaf:<commit-sha>
```

## Configure the toolkit

```bash
bin/init
```

Edit `config/overleaf.rc` and uncomment/add:

```bash
OVERLEAF_IMAGE_NAME=ghcr.io/altcar/overleaf
```

Edit `config/version` and set the tag you want, e.g.:

```
main
```

(or a commit SHA from the fork).

## Authenticate to GHCR (if the image is private)

```bash
echo "<TOKEN>" | docker login ghcr.io -u altcar --password-stdin
```

For a public package, no login is needed.

## Start

```bash
bin/docker-compose down   # if already running
bin/up
```

Open http://localhost/launchpad to create the first admin account.

## Notes

- The custom image currently uses the official base image `sharelatex/sharelatex-base:latest`.
  To build the base image (TeX Live etc.) from the fork too, run the
  `Build Overleaf CE image` workflow with `build_base` enabled, then set
  `OVERLEAF_BASE_TAG` to `ghcr.io/altcar/overleaf-base:<sha>` in `config/variables.env`.
- Real Overleaf runs as a Linux multi-service stack (web, docstore, filestore, clsi,
  MongoDB, Redis). There is no supported native Windows `.exe`.

## No-admin / portable option: GitHub Codespaces

This fork includes `.devcontainer/devcontainer.json`. In GitHub, open
`altcar/toolkit` â†’ **Code** â†’ **Codespaces** â†’ **Create codespace on master**.

The devcontainer:
- installs Docker inside the Codespace (Docker-in-Docker),
- runs `bin/init`, points the toolkit at `ghcr.io/altcar/overleaf:main`,
- binds Overleaf to port **8080** and forwards it,
- starts the stack automatically.

Then open the forwarded `http://localhost:8080/launchpad` in your browser to create
the admin account. No local Docker install or admin rights are needed (a Codespaces
plan with available minutes is required).
