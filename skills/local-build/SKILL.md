---
name: local-build
description: 'Produce and verify an installable local Apple build with Xcode. Use for Simulator apps, physical-device builds, archives, or artifacts for beta and UI testing on iPhone, iPad, Mac, Watch, TV or Vision Pro.'
---

# Local Mobile Build

First identify the destination, the intended behavior at launch, and whether the build needs signing. Simulator apps, signed device builds and store archives have different requirements. Match the artifact to the request.

1. Inspect the existing build scripts, package configuration, Xcode workspace or project and actual scheme (`xcodebuild -list`), and any XcodeGen or Tuist spec. Regenerate the project from its spec if one exists, never hand-edit a generated project.
2. For iOS Simulator, select the simulator destination and verify the scheme with Xcode's project listing. Use a device destination and the project's signing setup for physical hardware.
3. Use the Release configuration for UI tests or performance checks when Debug hides the problem. Identify the produced artifact from build output. Verify its identifier, configuration, and target before reporting it.
4. If the device or emulator is already available, install and run the build, then confirm the intended screen opens. If a build cannot run here, return the exact missing prerequisite and a command scoped to the project.

Create a reusable build script when asked or when the task needs repeated runs. Keep artifact paths predictable and preserve successful prior artifacts if the next build fails. Store submission is handled independently from local testing.


**Apple skills.** `ios-simulator` (simctl), `debugging-instruments`, `device-interaction`. The Xcode MCP (`xcode` server) can build and run previews when Xcode is open.
