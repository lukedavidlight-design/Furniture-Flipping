# Flip Ledger

A private, installable PWA for tracking a furniture flipping business — pieces,
bulk supplies, price history, photos, and profit. Works offline and, once you
connect Supabase, syncs across all your devices behind a login.

## Two ways to run it

- **Offline-only (default):** leave the Supabase config untouched and the app
  stores everything locally on one device. No login screen.
- **Synced (recommended):** connect a free Supabase project (below) and the app
  shows a login screen and syncs your data to every device you sign in on.

---

## Part A — Deploy on GitHub Pages

1. Upload all files to the repository root: `index.html`, `manifest.json`,
   `sw.js`, `config.js`, `supabase-setup.sql`, and the three `icon-*.png` files.
2. Repo **Settings → Pages → Source: Deploy from a branch → main / (root) → Save**.
3. After a minute the site is live at
   `https://YOUR-USERNAME.github.io/YOUR-REPO/`.

All paths are relative, so it works from a repo subpath with no edits.

## Part B — Connect Supabase (cross-device sync + login)

1. Go to supabase.com, sign up, and **New project**. Give it a name and a
   database password, pick the closest region, and wait ~2 minutes for it to
   finish setting up.
2. Open the **SQL Editor** (left sidebar) → **New query**. Paste the entire
   contents of `supabase-setup.sql`, then click **Run**. This creates your two
   tables and turns on the security rules that keep your data private.
3. Get your keys: click **Connect** in the top bar (or **Settings → API Keys**).
   Copy two things:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **Publishable key** — starts with `sb_publishable_…`
     (If your project is older and only shows legacy keys, use the **anon**
     key instead — it works the same way.)
   Never use a **secret** key here — only the publishable/anon one.
4. Open `config.js` (the only file you edit for keys) and paste your two values:
   ```js
   window.SUPABASE_URL      = "https://abcdefgh.supabase.co";
   window.SUPABASE_ANON_KEY = "sb_publishable_xxxxxxxx";
   ```
   Future app updates only touch `index.html`, so your keys here stay put.
5. Turn off email confirmation so you can log in immediately (optional but
   easiest for a personal app): **Authentication → Sign In / Providers →
   Email → turn off "Confirm email" → Save.** If you leave it on, you'll get a
   confirmation email to click before your first sign-in.
6. Re-upload `index.html` to GitHub. Open the site, tap **Sign up**, create your
   account once, and you're in. Sign in with the same email/password on your
   phone, laptop, anywhere — the data follows you.

The publishable key is designed to live in public client code; the security
rules from step 2 (Row Level Security) are what actually protect your data, so
they must be enabled — the SQL script does that for you.

---

## Install to your home screen

- **iPhone (Safari):** Share → **Add to Home Screen**.
- **Android (Chrome):** ⋮ menu → **Add to Home screen**.

Opens full-screen like a native app and works offline.

## Notes

- The little chip in the top-right shows who's signed in and a sync dot
  (green = up to date, amber = syncing, grey = offline). Tap it to sync
  manually or sign out.
- Offline edits are saved on the device and pushed up automatically when you're
  back online or reopen the app.
- The **Export CSV** button (Overview tab) is still there for backups/taxes.
- If you change the app files later, bump the `CACHE` version in `sw.js`
  (e.g. `flip-ledger-v3`) so devices pick up the update.
