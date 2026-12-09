# HELPAGE Universal 3.0.0 — Release handoff checklist

## Verified in this build environment (2026-12-09)
- [x] Node.js 22.16 runtime available; project requires Node.js 22.13+.
- [x] `npm run check` — server, frontend and service-worker syntax checks pass.
- [x] `npm test` — local API smoke test passes.
- [x] Health endpoint and static app delivery.
- [x] Account registration and session creation.
- [x] Authenticated data write/read persistence.
- [x] Logout and rejection of unauthenticated data access.
- [x] Same-origin enforcement for state-changing API requests.
- [x] Password-confirmed account deletion.
- [x] PWA manifest and 192px/512px icon assets included.
- [x] Dockerfile and persistent-volume Compose configuration included.
- [x] Windows and macOS/Linux local start scripts included.

## Required before a public production launch
- [ ] The actual operator completes and approves Privacy Policy and Terms, and adds legal name, contact, jurisdiction, retention and grievance details.
- [ ] Production domain, HTTPS reverse proxy and persistent host are configured by the operator.
- [ ] Production cookies are tested through the actual HTTPS proxy.
- [ ] Database backup, restore drill, monitoring, incident response and access controls are operational.
- [ ] Independent security assessment/penetration test and dependency review completed.
- [ ] Real-device compatibility testing on supported Android, iOS/iPadOS, Windows, macOS, Linux and ChromeOS devices completed.
- [ ] Accessibility testing with assistive technology and older adult users completed.
- [ ] Account recovery and verified email/phone ownership implemented before broad public account rollout.
- [ ] Family invitation/consent, verified volunteer onboarding, privileged admin workflows, real-time messaging and dispatch implemented if required by the product brief.
- [ ] Reminder reliability tested per platform; independent device alarms retained for critical medicines.
- [ ] Clinical, safeguarding, emergency-response and legal review obtained before presenting as a care or emergency-response product.
- [ ] Support contact, retention/deletion process, service monitoring and incident contact published.

## Platform delivery status

This package delivers a cross-platform **PWA + Node.js backend**. It does not contain signed native APK/AAB, IPA, MSIX/EXE, DMG or store submissions. See `PLATFORM-RELEASE-MATRIX.md`. Store distribution requires publisher accounts, identifiers, signing credentials, privacy declarations, platform-specific packaging and review by each store.

## Known product limitations / safety boundaries

- User account roles are selectable labels; the current build does not provide a verified volunteer workflow, family linking/approval or a privileged administrator console.
- Assistance requests are stored records, not live dispatch to verified responders.
- Reminders and browser notifications are best-effort, not guaranteed background alarms.
- No antivirus, device-wide malware scan, call/SMS interception, automatic emergency dispatch, SMS gateway or medical-record integration is provided.
- The scam checker is not proof that a message or link is safe.
- SQLite is not encrypted at rest by this application. The operator must secure the host and backups.
- No independent security, clinical, legal, safeguarding or emergency-response certification is claimed.

## Release decision

**Status: CROSS-PLATFORM PWA RELEASE PACKAGE / CONTROLLED PILOT ONLY. NOT APPROVED FOR PUBLIC PRODUCTION, APP-STORE DISTRIBUTION, OR SOLE EMERGENCY/MEDICATION RELIANCE.** The unchecked external and product requirements above must be completed before the operator authorises a public launch.
