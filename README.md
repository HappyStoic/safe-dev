# Safe Dev Image

Simple Docker image with dev tooling to locally run projects isolated from other local data - other projects, ssh keys and config, personal stuff, ... 

### Why?

* https://news.ycombinator.com/item?id=47582220
* https://snyk.io/articles/poisoned-security-scanner-backdooring-litellm/

### Tooling

- Debian `trixie` base image
- Usual cli tools and kits such as git, vim, gtop, make, curl, wget, jq, build tools, rsync, zip/unzip, `fd-find`, ...
- Python 3, `pip3`, and `venv`
- Go 1.26.x from the official upstream tarball
- Node.js 24.x from the official upstream tarball
- Latest `npm` and `pnpm`

### Build

```bash
make
```

Current build defaults in the Dockerfile:

- Node.js `24.14.1`
- Go `1.26.1`
- Python `3.13.5`

## Recommended wrapper

General use cases require host networking so that code inside the container can reach services bound to `localhost` on the host.

Add this shell function to your shell profile:

```bash
safe-dev() {
  docker run --rm -it \
    --network=host \
    -v "$PWD:/work" \
    -w /work \
    safe-dev "$@"
}
```

Example usage:

```bash
safe-dev npm install
safe-dev npm run dev
safe-dev pip install -r requirements.txt
safe-dev go test ./...
```

