# Instructor Rubric and Synthetic Evidence Provenance Checklist

> **Organizer-only location notice:** `Guides/` is excluded from the runtime Docker image (see `Dockerfile` and `.github/workflows/lab-validation.yml`). This document contains **no flags, passphrases, or challenge solutions**; full answer keys remain exclusively in the separate encrypted offline staff vault.

## 1. Fictional-Only and Safety Boundary

- Every account, post, capture, message, and service artifact in CosmoLog is fictional and created for defensive digital-investigation education.
- Run the lab bound to loopback (`127.0.0.1:3000`) inside an isolated classroom VM or container.
- Never connect participant exercises to live networks, external services, or operational infrastructure.

## 2. Competency Rubric (Spoiler-Free)

| Domain | Developing (1) | Proficient (2) | Exemplary (3) |
| --- | --- | --- | --- |
| **Input & Auth Hygiene (`core1`–`core7`)** | Identifies an issue symptom without tracing root cause | Traces untrusted input or identity claim to the vulnerable boundary | Documents both observation and defensive remediation without exposing live credentials |
| **Evidence Integrity (`forensic1`–`forensic7`)** | Opens downloaded files directly | Verifies file size and SHA-256 against Case Files manifest before inspecting working copies | Preserves originals, records tool versions, and cites exact artifact hashes in notes |
| **Timeline & Corroboration** | Relies on a single message or local display timestamp | Normalizes timestamps to UTC and compares at least two sources | Separates cancelled/test/decoy events from accepted records with verifiable citations |
| **Capstone Review (`capstone15`)** | Reviews source files without controlled replay | Compares baseline, reproduction, and patch-preview outcomes | Distinguishes active code paths from archived/inactive alternatives and explains the trust boundary |

## 3. Synthetic Evidence Provenance Checklist

Before distributing a lab session, confirm all seven offline case files match `public/attachments/cases/manifest.json` (and the live `GET /api/debrief` provenance block):

- [ ] `relay-transfer.pcap` (4,361 bytes, synthetic HTTP capture)
- [ ] `resolver-window.pcap` (1,890 bytes, synthetic DNS capture)
- [ ] `survey-photos.zip` (7,680 bytes, synthetic image/metadata bundle)
- [ ] `handoff-snapshot.zip` (1,008 bytes, synthetic SQLite/WAL snapshot)
- [ ] `removable-media.zip` (2,094 bytes, synthetic filesystem image bundle)
- [ ] `mail-review.zip` (1,641 bytes, synthetic email review bundle)
- [ ] `incident-timeline.zip` (1,045 bytes, synthetic multi-source UTC timeline bundle)

## 4. Repeatable Session Reset Procedure

- **Per-account reset (in-app):** Participants can click **Reset my mission progress** inside the Mission journal debrief section (`POST /api/missions/reset`), which clears only that account's recorded solves and capstone checkpoints.
- **Full lab reset (organizer):** Stop the container (`docker compose down`), reset `database.sqlite`, and restart (`docker compose up -d`).
- **Pre-event check:** Confirm repository visibility and access controls separately before inviting participants, since public source history cannot conceal fixed flags.
