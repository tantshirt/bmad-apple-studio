---
name: theming
description: 'Set up or improve semantic color tokens, light and dark appearance, system colors, and navigation theming in an Apple app. Use when color choices diverge across screens or the app needs a coherent appearance system.'
---

# Mobile Theming

Find the current color source, theme provider, navigation theme, system appearance observer, and user setting if present. Start from Apple's semantic colors and the project's asset catalog or design-system file.

1. Start with meanings used by the app, such as background, surface, primary text, secondary text, border, accent, and on-accent. Resolve them in one place for light and dark mode. Preserve the user's appearance preference.
2. Use system tokens when platform adaptation improves the design. Provide stable fallback values for platforms, versions, or surfaces that need concrete colors. Define how the brand accent interacts with dynamic system colors before adding a dynamic option.
3. Connect the same color source to navigation, modal chrome, status bars, and UI controls through the existing providers. Migrate a representative screen before replacing hardcoded styles elsewhere.
4. Test changing appearance while the app is running, then reopen it to verify any preference persists. Check contrast for labels, disabled controls, icons, and text over the accent color.

If there is no repo, return a light/dark token table and one example screen mapping. If implementing, report where the tokens live, which surfaces migrated, and what was verified.


**Apple skills.** `swiftui-specialist`, `swiftui-liquid-glass`, `ios-accessibility` (contrast, Increase Contrast). Brand law lives in the `design-council` charter.
