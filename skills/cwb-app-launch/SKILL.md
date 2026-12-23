---
name: cwb-app-launch
description: 'Check a mobile app''s readiness for internal beta, public beta, or store submission. Use for release checklists, App Review preparation, testing release candidates, or choosing a native build versus an over-the-air update.'
---

# App Launch

Identify the target platform, distribution track, candidate version, and the workflow that has to succeed. For current submission rules, check Apple's App Review Guidelines and App Store Connect help. Describe requirements in terms of the actual app features and distribution track.

1. Verify the candidate's identity, build profile, signing and environment, and test a clean install on the target device. When users are upgrading, test with a representative existing install and data. Include the core flow, lost network, and denied permissions where relevant.
2. Prepare listing details and privacy disclosures from actual product behavior. Compare screenshots with the candidate. If sign-in or a paywall affects the reviewer path, verify test access, purchase restoration, and clear review instructions as applicable.
3. Choose the rollout: TestFlight internal, public TestFlight link, then App Store with phased release where it fits. Changes behind remote config still need the shipped binary to handle every value. Any code change needs a new build.
4. Group evidence into passed, failed, and unchecked. Distinguish blockers for the chosen track from improvements that can wait. Provide the next step with the greatest impact on readiness.

If the user only supplies an idea or screenshots, produce a tailored checklist with observable checks. When an artifact is available, report the version and checks actually run. Submit or release only when the user requests the external action.

**Optional CWB examples.** Code with Beto's launch checklist emphasizes the full customer journey, including support, and its OTA release guide explains why delivery depends on the installed runtime. Apply what fits the user's release. [Launch checklist](https://codewithbeto.dev/blog/5-things-before-launching-an-app) · [OTA release management](https://codewithbeto.dev/blog/react-native-ota-release-management)

**Apple skills.** `app-store-review`, `app-store-preflight-skills`, `privacy-manifests`, `rejection-handler`. App Store Connect work goes through the `asc` CLI (agent: `apple-agent-launch`).
