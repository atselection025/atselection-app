# AT Selection — Wholesale B2B Catalog & Order App

Official Flutter Web & Android wholesale catalog application for **AT Selection** (City Plaza Complex, Dewan Devdi, Hyderabad).

- **Live Web Portal (Mobile, PC & Laptop):** https://atselection-app.web.app/
- **Owner OTP Desk:** https://atselection-app.web.app/?owner=1
- **Privacy Policy:** https://atselection-app.web.app/privacy.html

## Features
- **Bilingual B2B Catalog (English / తెలుగు):** Searchable catalog synced with `products.json`, category story bubbles, and size filters.
- **Direct WhatsApp Order & Bilty Inquiry (`+91 9701515477`):** Opens pre-filled WhatsApp order messages with per-item clickable product photo URLs and combined `?order=` photo gallery links, plus Transport/Bilty LR tracking.
- **4-Digit WhatsApp OTP Gate (Firebase Auth + Cloud Firestore):** Visitor/Developer OTP requests to Owner WhatsApp with selectable `3 Hrs`, `12 Hrs`, and `24 Hrs` validity windows and real-time Owner approval/revocation.
- **Google Play Store Build Automation:** GitHub Actions workflow at [`.github/workflows/android-playstore.yml`](.github/workflows/android-playstore.yml) and setup instructions in [`PLAY_STORE_RELEASE_GUIDE.md`](PLAY_STORE_RELEASE_GUIDE.md).
