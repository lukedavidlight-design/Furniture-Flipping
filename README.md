# Flip Ledger

A private, installable PWA for tracking a furniture flipping business — pieces, bulk supplies, price history, photos, and profit.

All data lives in your browser's IndexedDB on your device. Nothing is sent anywhere. Use the CSV export button on the Overview tab for backups.

## Deploy on GitHub Pages

1. Create a new repository on GitHub (it can be public or private — private repos need GitHub Pro for Pages, so public is fine since the site contains no data, only the empty app).
2. Upload these files to the repository root: `index.html`, `manifest.json`, `sw.js`, `icon-192.png`, `icon-512.png`, `icon-maskable-512.png`.
3. In the repo: **Settings → Pages → Source: Deploy from a branch → Branch: main / (root) → Save**.
4. After a minute, your site is live at `https://YOUR-USERNAME.github.io/YOUR-REPO/`.

All paths in the app are relative, so it works from a repo subpath with no edits.

## Install to your home screen

- **iPhone (Safari):** open the site → Share button → **Add to Home Screen**.
- **Android (Chrome):** open the site → ⋮ menu → **Add to Home screen** (or the install banner).

Once installed it opens full-screen like a native app and works offline.

## Important notes

- **Data is per-device and per-browser.** The phone you install it on holds the data. Clearing site data in browser settings will erase it — export a CSV now and then.
- If you update the app files later, bump the `CACHE` version string at the top of `sw.js` (e.g. `flip-ledger-v2`) so devices pick up the new version.
