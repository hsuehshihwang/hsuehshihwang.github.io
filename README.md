---
title: README
style: default
---

# README

## Local preview

The repository contains the site source; Jekyll is not bundled with it.

### Static preview

Python 3 is the only requirement for the static server:

```bash
./server.sh
```

This serves the repository files at <http://127.0.0.1:4000/>. It does not
convert Markdown or apply the Jekyll layout.

### Jekyll preview

Install Ruby and Jekyll once, then run:

```bash
./jekyll.sh
```

On macOS:

```bash
gem install --user-install jekyll
```

On Ubuntu 24.04:

```bash
sudo apt update
sudo apt install ruby-full build-essential zlib1g-dev
gem install --user-install jekyll
```

The script detects Jekyll from the normal command path and from the
RubyGems user-install path on both macOS and Linux. A different port can be
provided, for example `./jekyll.sh 4001`.

By default, both servers accept connections only from the local machine. To
make a temporary LAN preview available to other devices, bind to all network
interfaces:

```bash
HOST=0.0.0.0 ./jekyll.sh
```

Then open `http://<machine-local-IP>:4000/` from another device. Do not expose
the Jekyll development server directly to the public Internet; use a secured
reverse proxy for that purpose.
