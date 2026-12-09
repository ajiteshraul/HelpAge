# HELPAGE 3.0.0 — Platform release matrix

HELPAGE is delivered as a responsive Progressive Web App (PWA) with a Node.js server. The same HTTPS web origin is used across supported devices.

| Platform | Delivery in this package | Notes |
|---|---|---|
| Android phones/tablets | Installable PWA in a supported browser | Native APK/AAB and Play Store listing are not included. |
| iPhone/iPad | Add to Home Screen in Safari | iOS limits some background and browser APIs. No signed IPA/App Store submission is included. |
| Windows 10/11 | Installable PWA in Edge/Chrome; run server locally | No signed MSIX/EXE installer is included. |
| macOS | Installable PWA in a supported browser; run server locally | No signed/notarised DMG or Mac App Store submission is included. |
| Linux | Installable PWA in a supported browser; run server locally or Docker | Distribution packages are not included. |
| ChromeOS | Installable PWA in Chrome | Browser/API compatibility varies by managed device. |
| Smart TVs/feature phones/IoT appliances | Not guaranteed | Many lack a supported browser, secure storage or PWA installation. |

## Required release steps by platform

1. Deploy the Node service to a supported host with a persistent volume and HTTPS.
2. Configure a production domain and verify `/api/health`.
3. Open the HTTPS domain on each supported platform and install using the browser's install/Add to Home Screen action.
4. Execute the device test plan in `RELEASE-CHECKLIST.md` on physical devices.
5. If native store packages are required, commission separate Android, iOS, Windows and macOS native packaging, signing, privacy declarations and store review. These cannot be created or submitted without the publisher's developer accounts, signing keys, identifiers, legal details and device QA.
