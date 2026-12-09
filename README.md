# HELPAGE UNIVERSAL 2.1.0-rc1 — Release Candidate

**Care That Connects. Support That Never Feels Far.**

HELPAGE is a responsive Progressive Web App with a Node.js backend and persistent SQLite database. This package is a **tested release candidate for controlled evaluation**, not an approved public production release. It includes a bespoke shield-and-heart brand mark, install icons, user-initiated browser/OS integrations, and a repeatable API smoke test.

## Release status

This is a cross-platform PWA + Node.js backend package for controlled pilot and deployment preparation. It is **not** a signed native app or an independently approved public production release. Review `RELEASE-CHECKLIST.md`, `PLATFORM-RELEASE-MATRIX.md`, `PRIVACY-POLICY.md` and `TERMS-OF-USE-DRAFT.md` before deployment.

## Run locally

Requirements: **Node.js 22.13+** (uses the built-in `node:sqlite` module; no npm packages are required).

- **Windows:** double-click `START-HELPAGE-WINDOWS.bat`.
- **macOS/Linux:** run `chmod +x START-HELPAGE-MAC-LINUX.sh` once, then `./START-HELPAGE-MAC-LINUX.sh`.
- Or run `npm start` in this folder.

Open `http://localhost:8080`. The database is created automatically at `data/helpage.sqlite`.

## Included application features

The current app provides account-scoped records for contacts, medicines, reminders and assistance requests. Account type selection is not the same as a verified role/permission system.

- Login and registration with server-side password hashing (scrypt), HttpOnly SameSite session cookies, logout, and password-confirmed account deletion.
- Per-account records persisted in SQLite and synchronised between devices when they use the same deployed server.
- Responsive senior-friendly interface with emerald/teal/ivory theme, bespoke HELPAGE logo, dark appearance, large text and high contrast.
- Senior, family/caregiver and volunteer account types.
- Medicine list and reminder records; trusted contacts; assistance request records; scam-warning text checker; safety information; personal data export.
- Emergency dialler links for India 112 and cyber-fraud helpline 1930.
- Installable PWA manifest with 192px and 512px app icons, service-worker app-shell caching, and offline shell fallback.

## Safe device / OS integrations

HELPAGE uses **standard, permission-based browser and operating-system interfaces**. It does not patch, root, jailbreak, modify system settings, install drivers, or request administrator privileges.

- **Phone:** `tel:` links open the device's dialler; the user confirms the call.
- **Contacts:** on compatible Android browsers, the Contact Picker lets the user choose an individual contact. Otherwise, enter the details manually. HELPAGE does not read the full address book.
- **Location:** geolocation is requested only after the user selects Share location; the user chooses how to share the resulting map link.
- **Notifications:** browser permission is requested only after the user selects Allow notifications. Delivery depends on browser and OS background limits.
- **Voice:** speech synthesis reads visible page content locally where supported; no audio recording is uploaded.
- **Sharing:** the native share sheet is used where available, with copy/prompt fallbacks.
- **Install:** install prompt is used where the browser exposes it; otherwise the browser's Add to Home Screen / Install menu is used.
- **Export:** records are downloaded as a user-requested JSON backup.

All permissions remain optional. Denying a permission does not prevent the rest of the app from working. There is no silent access to contacts, microphone, camera, files, SMS, calls or location.

## Use across devices

For shared accounts and records, deploy this Node server to a host with a **persistent disk and HTTPS**, then open the same HTTPS origin on each device. SQLite data lives in `data/helpage.sqlite`; protect and back it up. A static-only host is not sufficient for account sync.

## Platform notes

- **Android:** install from Chrome or another compatible browser over HTTPS. Contact Picker support varies by browser/version.
- **iPhone/iPad:** use Safari's Add to Home Screen; some browser APIs are unavailable or limited on iOS.
- **Windows/macOS/Linux/Chromebook:** use a current browser; install as a PWA where supported.
- Smart TVs, feature phones and appliances without modern browser/PWA support are not guaranteed.

## Important limitations — read before real-world use

- This is not a native Android APK, signed Windows installer, or iOS App Store application. It is a cross-platform PWA with a Node backend.
- Browser reminders are best-effort and may not fire when the app/browser is closed or the OS suspends it. Use the device's built-in alarm as a backup for important medicines.
- Assistance requests are stored in the user's account; no real volunteer dispatch, verification, live chat/video or family invitation/approval workflow is connected yet.
- No automatic emergency dispatch, SMS gateway, call/SMS interception, caller-ID verification, malware scanning, antivirus, device-wide threat blocking or medical-record integration is provided.
- The scam checker flags selected text patterns only. A message that passes is not necessarily safe.
- The database is not encrypted at rest by this app. Protect the host and backups. Use HTTPS for non-local deployment.
- The project has not undergone independent penetration testing, clinical validation, or emergency-response certification. Do not rely on it as the sole means of emergency or medication safety.

## Validation performed for this release candidate

Run `npm run check` and `npm test`. The checks passed in the build environment on Node.js 22.16.0. The smoke test covers health, static delivery, registration, session creation, authenticated persistence, logout, unauthenticated denial, same-origin enforcement and password-confirmed account deletion.

A full browser/device matrix, accessibility evaluation with users, independent security review and external HTTPS deployment test have not been performed. See `RELEASE-CHECKLIST.md` for release blockers.

## Deployment and platform handoff

- Docker deployment: see `PRODUCTION-DEPLOYMENT.md` and `compose.yaml`.
- Platform capability and native-store packaging status: see `PLATFORM-RELEASE-MATRIX.md`.
- Release gates and limitations: see `RELEASE-CHECKLIST.md`.
