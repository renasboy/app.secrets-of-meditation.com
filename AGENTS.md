# Secrets of Meditation

Build a quiet, accessible, completely offline Android practice. Keep the existing identity, approved interface, timing and audio unless a change is requested. No accounts, ads, analytics, payments, network dependencies or gamification. Use American English. Code is GPLv3. Preserve recording credits.

## Start small

1. Read [HANDOVER.md](HANDOVER.md) and check Git status, branch and base. Use the owner's current main or supplied bundle. Protect local changes. If histories differ, compare them before integrating. Never assume a previous chat's workspace or signing credentials survived.
2. Read only the relevant references in [docs](docs/README.md). Consult the actual code and tests before editing. Treat mockups as references and proposals as unapproved. Keep future versions and goals in the current request.
3. Discuss substantial new ideas before implementing. Once a change is approved, implement and verify it. Keep replies brief, flag uncertainty, challenge questionable assumptions and spare the owner repeated explanations. A little humor is welcome.

## Delivery

- Use the editable Kotlin build. Preserve the preview application ID, launcher label, data keys and signing identity. Avoid the historical bootstrap for new builds.
- Run relevant tests and report what still requires a phone. Keep the changelog, decision record, audio inventory and design references current when their subject changes.
- For app releases deliver a tested APK first. Use the existing preview key only if available and authorized. Otherwise deliver an unsigned APK for local signing. Never ask for a private key or commit credentials.
- Wait for explicit approval of the tested APK before preparing a tagged release bundle. Use releases/ and the repository scripts. No developer ZIPs unless requested. No push, publication or history rewrite without explicit authorization. A documentation-only handover needs no APK or new version tag.
