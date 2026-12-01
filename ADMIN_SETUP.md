# Tamim Sirajee website — one-time hosting setup

The author-facing dashboard is at `/admin/`. It uses Static CMS + Netlify Identity + Git Gateway. Authors log in on the website's own admin page; they do not need to open GitHub or another CMS.

## One-time owner setup
1. In Netlify, choose **Add new site → Import an existing project** and connect GitHub repository `siamparvez/tamim-sirajee`.
2. Deploy with the included `netlify.toml` (publish directory is the repository root).
3. In the Netlify site dashboard, open **Integrations / Identity** (or **Identity**) and enable Identity.
4. Under Identity settings, set registration to **Invite only**. Invite Tamim's email address.
5. Enable **Git Gateway** from Identity → Services → Git Gateway.
6. In `admin/config.yml`, replace `YOUR-NETLIFY-SITE.netlify.app` with the actual Netlify site hostname, then commit the change.
7. Open the site's `/admin/` URL and accept the Identity invitation. From then on, Tamim can sign in and publish from this page.

## Features
- Create, edit and delete articles, stories and poems.
- Upload a cover image into `assets/uploads`.
- Draft/publish flag, author, category, date and excerpt.
- Git Gateway writes content to the repository securely; no GitHub token is exposed in browser code.

## Important
This repository cannot securely create an online password-only admin backend on GitHub Pages by itself. The Netlify deployment and one-time Identity/Git Gateway activation are required server-side steps. Do not put a GitHub personal access token or admin password in HTML/JavaScript.
