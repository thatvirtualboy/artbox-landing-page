# Artbox website

The public landing page for [artbox.app](https://artbox.app), hosted on GitHub Pages from the root of `master`.

## Editing and preview

The home page is plain HTML in `index.html`, with its stylesheet and optimized images in `assets/site/`. The optional `memories.js` lets visitors choose an earlier piece in the Then & Now demo. Without JavaScript the original comparison stays visible.

To preview the entire site, including `/changelog/`, build with Jekyll and run `python3 -m http.server 4173 --bind 127.0.0.1 --directory _site`. Open `http://127.0.0.1:4173`. Edit release notes in `_pages/changelog.md` and update the version, date and description in `_layouts/updates.html`.

Push to `master` to publish. Keep `CNAME` set to `artbox.app`. GitHub Pages builds should succeed before considering an update live.

## Content and assets

- App Store destination: https://apps.apple.com/app/id1557964462
- Gallery and Memories screenshots use the December 2026 iPhone Duo marketing captures. The artwork comes from the same campaign’s sample gallery and App Store graphics.
- Outfit is self-hosted with its license in `assets/site/outfit-license.txt`.
- Photo book image: the Artbox iOS app's existing marketing asset.
- App icon: the published App Store icon.
- The App Store badge comes from the original website.
- The download at `assets/artbox-presskit.zip` includes an offline index, a fact sheet, December screenshots, book images, campaign artwork and social graphics. Keep the original icon under Brand and earlier screenshots and promos under Archive when refreshing the kit.
- Free download, optional Artbox+, family sharing requirements, and device support checked against the public App Store listing and the app's FAQ.
- `/terms/` directs to Apple's standard EULA, as linked from the app.

The page includes a direct App Store link, Apple Smart App Banner, canonical URL, Open Graph and Twitter/X large-image card metadata, structured app data, sitemap, responsive styles, native FAQ disclosures, keyboard focus indicators, and reduced-motion support. No tracking or analytics service is added.

## Social preview

`assets/site/artbox-social-v2.png` is the 1200 × 630 sharing image. It pairs the two drawings of Marmalade with the slogan “For the art you can’t part with.” The home and release pages reference the same versioned file.

To regenerate the card on macOS, run `swift design/render-social-card.swift` from the website root. The `design` folder is excluded from the published site. Inspect the PNG after editing. When changing a published card, give the image a new versioned filename and update the image URLs in `index.html` and `_layouts/updates.html`, since sharing platforms cache images and page metadata.

## Privacy policy

`privacypolicy/index.html` is the public policy. It describes gallery/iCloud storage, optional AI and printing transfers, purchases, analytics, cloud-account deletion, and retained order data based on the app and backend source. Update it when those practices change. The backend currently has no fixed automatic deletion date for completed order records or ordered-book PDFs; do not claim one unless implemented.
