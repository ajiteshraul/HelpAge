# HELPAGE Privacy Notice — Release Candidate

**Status:** Draft for review. This notice must be reviewed and completed by the organisation operating the deployed service before public launch.

## Information handled

HELPAGE stores the account name, username/email identifier, account type, a salted password hash, session records, and information the account holder enters into the app (such as trusted-contact details, medicine labels/times, reminders and assistance-request notes). The server stores care records in its SQLite database. Passwords are not stored in plain text.

## Device permissions

Location is requested only after the user chooses the location-sharing action. The resulting map link is passed to the device's share interface; HELPAGE does not persist the GPS coordinates in its account database. Contact import uses the browser's single-contact picker where available; otherwise details can be entered manually. The app does not read the full address book. Calls open the system dialler and require the user's confirmation. Voice read-out uses local speech synthesis where available. Notification permission is optional.

## Sharing and recipients

Account records are associated with the signed-in account and synchronised through the server hosting this installation. Anyone with authorised access to that account may see its saved records. Users should not enter information they do not have permission to store. The current release candidate does not implement family invitation/approval, volunteer dispatch, or live messaging.

## Security and retention

The server uses password hashing, HttpOnly session cookies, same-origin checks for state-changing API requests, rate limiting, and standard browser security headers. The current SQLite database is not encrypted at rest by the application. The service operator must secure the host, HTTPS configuration, database volume and backups, define retention periods, and handle access/deletion requests.

## No sale or analytics claim

This build contains no integrated advertising or analytics SDK. The operator must review hosting, email, monitoring and other third-party services before launch and update this notice accordingly.

## Contact and legal completion

Before public release, replace this section with the operating organisation's legal name, postal address, privacy contact email, grievance contact (if applicable), retention schedule, applicable jurisdictional disclosures, and effective date. Do not publish this draft as a final legal notice.
