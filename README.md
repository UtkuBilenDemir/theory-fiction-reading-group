# Theory-Fiction Reading Group

Static website for the independent English-language Theory-Fiction Reading Group in Vienna.

Live domain: <https://theory-fiction.utkubilen.de>
Source: <https://github.com/UtkuBilenDemir/theory-fiction-reading-group>

## Architecture

- Plain HTML and CSS with no build step
- Self-hosted iA Writer Duo and Mono fonts
- No JavaScript, analytics, cookies, forms, or third-party runtime assets
- Hosted by Nginx on `65.21.63.103`
- Web root: `/var/www/theory-fiction.utkubilen.de`
- Nginx site: `/etc/nginx/sites-available/theory-fiction`
- Versioned Nginx reference: `ops/nginx.conf`
- DNS: `A theory-fiction.utkubilen.de → 65.21.63.103`
- HTTPS: Let's Encrypt certificate managed and renewed by Certbot
- Registration: `mailto:` links to `theory-fiction@utkubilen.de`
- Email: Namecheap Private Email alias routed to `mail@utkubilen.de`

## Deployment

Commit changes and run:

```sh
./deploy.sh
```

The script uploads only public site files (`index.html`, `404.html`, `assets/`,
`robots.txt`, and `sitemap.xml`), installs them in the Nginx web root, and
checks the live HTTPS response. It does not change DNS, Nginx, or certificates.

## Local preview

```sh
python3 -m http.server 8000
```

Then open <http://localhost:8000>.

## Design

Swiss/International Typographic Style with editorial-brutalist elements:
oversized type, a strict grid, monospace typography, thin rules, restrained
colour, and minimal ornament.
