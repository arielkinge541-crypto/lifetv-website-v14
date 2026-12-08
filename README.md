# LifeTV — Landing Page (v14)

Landing page for **LifeTV**, the TV app for watching church services, crusades,
and faith programs from the Pentecostal Missionary Church of Christ (4th Watch)
— live, on-demand, and free.

- **Live site:** https://arielkinge541-crypto.github.io/lifetv-website-v14/
- **Get the app:** https://play.google.com/store/apps/details?id=org.pmcc4thwatch.lifetv

LifeTV is a non-profit ministry project.

## What's in this repo

- `index.html` — the whole landing page in one file (content, styling, admin).
- `assets/` — photos used by the page: the background photo
  (`lifetv-hero-bg.png`: the family watching LifeTV together) and the framed
  hero shot (`lifetv-hero-v3.webp`).
- `Dockerfile`, `nginx.conf`, `docker-compose.yml`, `deploy.sh` — run the
  site in Docker (see "Run it with Docker" below).

The page is published with **GitHub Pages** from the `main` branch. Any push to
`main` updates the live site.

## What's on the page

- Hero with the family photo, headline, and a Download button that goes
  straight to Google Play.
- "See it on TV" showcase and "Watch LifeTV" promo (real app screenshots).
- Programs, featured episodes, "Marami kang mapapanood" tiles, features, FAQ.
- Every Download button opens the Play Store directly — no install popups.

## Built-in admin panel

Open the live site and add `#/admin` to the address. The admin panel lets
editors change the badge, headline, text, photos, programs, episodes, and
download link, and switch the theme between light and dark (the switch lives
only inside the admin, after login).

> Edits made in the admin are saved only in that browser at first. To publish
> them so everyone sees them, use **📡 I-publish sa live site** in the admin
> (it needs a GitHub token saved in that box once). If Publish is not set up,
> use **Download updated site** instead, then upload the downloaded
> `index.html` here, replacing the existing one.

## Run it with Docker

The site is a plain static page, so it runs anywhere — including in Docker
on a server or VM:

```sh
./deploy.sh            # serve on http://localhost:8080
PORT=9000 ./deploy.sh  # serve on http://localhost:9000
```

`deploy.sh` checks Docker, builds the image, (re)starts the container, and
waits until the page answers. Stop it later with `docker compose down`.
The page itself is never cached (`index.html` is served with `no-cache`),
so an admin Publish shows up at once; photos under `assets/` are cached
for 30 days.

## Notes

- The background photo (`assets/lifetv-hero-bg.png`) and the framed hero shot
  (`assets/lifetv-hero-v3.webp`) are the approved family/TV pictures — do not
  replace them with a different photo without approval.
- This repo is only the **website**. The LifeTV TV app itself (Android TV /
  Google Play build) is a separate project.
