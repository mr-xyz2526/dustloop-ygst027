# DustLoop — Code Maniacs (YGST027)

DustLoop is a Flutter and Serverpod hackathon prototype for tracking debris from a public report through official review, crew collection, partner receipt and verified recovery. It uses PostgreSQL, Serverpod's built-in email authentication and private evidence storage.

## Demo roles

Each participant signs in with a separate email address. In local development, the email verification code appears in the Serverpod log in App Studio. After sign-in, open the account menu and choose **Enter demo role code**.

| Role | Code |
| --- | --- |
| Public reporter | No code; the default role |
| Official | `DUST-OFFICIAL-027` |
| Crew lead | `DUST-CREW-027` |
| Recovery partner | `DUST-PARTNER-027` |

These codes are for a controlled hackathon demonstration. Replace them with managed staff accounts before real public use.

## Walk through a case

1. As a public reporter, choose **Report debris**, add a photo, description, area and location, and submit. My Reports displays the tracking number and event history. With a Gemini key configured, the server adds an image-only material and size suggestion. Otherwise, material starts as unknown. Every case stays in official review.
2. As an official, open the new case, inspect the photo, priority explanation and nearby-case warning, and choose **Review**. Classify the material and approve it or record a reason for requesting information, marking a duplicate, rejecting or holding unsafe material.
3. Open the case, review the image based material and size suggestion when Gemini is configured, then inspect the capability and workload matched crew and destination. An official confirms the classification and dispatch before work starts. Demo crews and facilities are fictional.
4. As the crew lead, sort the worklist by priority, status, area or time; open a task to view the report coordinates and destination. Choose **Get directions** to request an OSRM driving route from the device's current location (or enter a starting coordinate manually). DustLoop asks before sharing the current and site coordinates with OSRM. The route preview draws the returned road geometry without loading map tiles. Accept the job, mark arrival, then record items, dust controls, measured weight and an after photo. If material is unsafe, place it on hold for official review. If the material type changes at collection, the official can change the destination before receipt.
5. As the recovery partner, enter the received weight and a receipt reference.
6. As the official, inspect the after photo and receipt, then choose **Verify & close**. The analytics page adds the received weight to verified recovery only after this step. A closed case can be reopened with a reason; the old receipt stops counting until it is verified again. **Copy case ledger CSV** provides the case provenance.
7. The official dashboard also has a clearly marked **simulated** camera candidate for human validation.

The official analytics view shows a seven-day activity trend, verified material mix, priority distribution, case pipeline, report hotspots and verified recovery destinations. Crew measurements and verified receipts are displayed separately.

OSRM's public demo route service is best-effort and is intended for reasonable prototype use, not production navigation. It may be unavailable or have outdated route data. The preview does not show map tiles; it draws the road geometry and maneuvers returned by OSRM.

## Optional Gemini image suggestions

The feature works without an API key: reports remain in official review with unknown material. To enable it locally, add `geminiApiKey: YOUR_KEY` under `development:` in `testing_server/config/passwords.yaml`, then use Full Restart in App Studio. Keep that file private; it is ignored by Git. For Cloud, add the same secret in the Cloud publishing flow before updating the deployment. Do not put the key in Flutter code, GitHub, or chat.

The server sends the private report photo to Google's Gemini API once at submission, using the `gemini-3.8-flash` model. It stores the suggested category, size, confidence and model name with the case, and a structured record in the case ledger. Invalid or unavailable results fall back to unknown. The confidence is an image-only estimate, not a calibrated probability. Officials still verify material and make every assignment decision.

## Current limits

There is no SMS provider, live camera feed, configured image-model key or real municipal facility integration. Location can be entered as coordinates when browser location permission is unavailable. Road routes are estimates and do not provide live traffic or navigation. The app does not claim measured dust or emissions reduction.

This project is the App Studio workspace at `D:\tesstingg\testing`. Its Serverpod runner applied the DustLoop migration, and the phone and desktop dashboards and analytics have been checked in the App Studio preview. The full role walkthrough and cloud publication still need to be checked. Publishing to Serverpod Cloud happens from **Publish to Cloud** in App Studio when the user is ready.
