# moonson — Developer Portfolio

Personal developer portfolio for **moonson** — software developer, JavaScript / Node.js developer, WhatsApp bot developer, automation & API enthusiast, and digital creator.

Live site: deployed on Fly.io (see below).

## What's in this repo

- `index.html` — the whole site in one self-contained file (semantic HTML, CSS and JavaScript, no build step, no dependencies).
- `Dockerfile` — serves the site with nginx for Fly.io hosting.
- `fly.toml` — Fly.io app configuration.

## Run locally

```bash
# Any static server works, e.g. Python:
python3 -m http.server 8000
# then open http://localhost:8000
```

Or just open `index.html` in a browser.

## Primary domain

The site rewrites its canonical and Open Graph URLs from one setting, so either of your domains can be primary.

In `index.html`, near the bottom of the file, find:

```js
var PRIMARY_DOMAIN = "";
```

Set it to your chosen primary domain, including `https://`, for example:

```js
var PRIMARY_DOMAIN = "https://your-primary-domain";
```

Leave it empty and the page falls back to the URL it is served from.

DNS / custom-domain setup (no records are hard-coded here — copy them from your host):

1. Deploy the site to your host.
2. In the host's "custom domain" settings, add both domains.
3. At each domain's registrar / DNS panel, add exactly the DNS records your host shows you (usually an A record for the root domain and a CNAME for `www`).
4. Pick one domain as primary. In the host's settings, set the other domain to redirect to the primary.
5. HTTPS is issued by the host once the DNS records resolve.

## Add a project

Project cards are rendered from the `PROJECTS` list in the `<script>` at the bottom of `index.html`. To add one, copy an existing project block in that list, change its fields (title, description, tags, links, category), and it appears on the page — no layout changes needed. The filter buttons use the `category` field.

## Deploy to Fly.io

```bash
flyctl deploy
```

The app name is set in `fly.toml`. First deploy needs a Fly.io account and `flyctl auth login`.
