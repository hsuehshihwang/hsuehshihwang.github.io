# Project Handoff

## Project

This repository is a GitHub Pages user site for Ralph Wang:

```text
https://hsuehshihwang.github.io/
```

The GitHub repository is `hsuehshihwang/hsuehshihwang.github.io`.

## Site Technology

- Jekyll generates HTML from Markdown.
- The site uses a custom layout in `_layouts/default.html`.
- The site style is in `assets/css/style.css`.
- Mermaid diagrams are loaded from a CDN in the layout.
- `_config.yml` contains the site title, description, URL, author, and Markdown settings.

## Local Preview

Run the dependency-free Python server for static files:

```bash
./server.sh
```

Run the Jekyll preview for Markdown and layouts:

```bash
./jekyll.sh
```

The default local URL is `http://127.0.0.1:4000/`. A different port can be supplied:

```bash
./jekyll.sh 4001
```

Jekyll uses the macOS user-installed Ruby gems. The installed Jekyll version is 3.9.5.

## Important Files

```text
index.md                    Homepage
_config.yml                Jekyll configuration
_layouts/default.html      Shared HTML layout and navigation
assets/css/style.css       Typora-like responsive style
server.sh                  Python static server
jekyll.sh                  Jekyll preview server
robots.txt                 Search crawler rules
sitemap.xml                Search sitemap
pages/profile.d/index.md   Main profile page
pages/openwrt/index.md     OpenWrt introduction and experience
pages/rdk-b/index.md       RDK-B introduction and experience
pages/xgs-pon/index.md     XGS-PON introduction
pages/yocto/index.md       Yocto Project introduction
```

## Markdown Rules

Jekyll pages need front matter at the top:

```markdown
---
layout: default
title: Page Title
description: Short page description for search engines.
---
```

The filename controls the URL. For example, `pages/openwrt/index.md` becomes `/pages/openwrt/`.

## Profile Links

The profile links the OpenWrt, RDK-B, XGS-PON, and Yocto keywords to their dedicated pages. Keep the profile page concise and put detailed technical explanations on the topic pages.

## SEO

SEO metadata is in the shared layout. `robots.txt` and `sitemap.xml` are already configured for Google Search.

Google Search Console was used to verify the site. After deployment, submit:

```text
https://hsuehshihwang.github.io/sitemap.xml
```

URL Inspection can request indexing, but Google may take days or weeks to index pages. “Google can index this URL” means the page is available to Google, not necessarily indexed yet.

## Git Rules

`.gitignore` excludes `.venv/`, `_site/`, Jekyll cache files, and Python cache files. Do not commit generated files or virtual environments.

The deployment branch is `master`. GitHub Pages is configured to deploy from the repository root.

Typical workflow:

```bash
git status
git add .
git commit -m "Describe the change"
git push origin master
```

## Next Ideas

- Improve the profile summary and technical wording.
- Add project diagrams with Mermaid where useful.
- Add a PDF download or browser print workflow.
- Add a profile photo or project images if desired.
- Review the pages on mobile after each major style change.
