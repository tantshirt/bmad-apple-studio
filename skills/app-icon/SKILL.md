---
name: app-icon
description: 'Create, prepare, or integrate an Apple app icon. Use for icon concepts, adapting supplied artwork, Icon Composer layered icons, asset catalogs, and light, dark, tinted and clear appearances on iPhone, iPad, Mac, Watch and Vision Pro.'
---

# App Icon

Read the app's purpose and existing branding. Inspect its real platform configuration and assets. If no artwork is supplied, provide a brief with a single recognizable motif, a palette, and a composition that reads at launcher size. Use the available design or image tool when the user asks for artwork.

1. Start from one motif and preview it at actual launcher sizes. Check similarity to nearby icons, silhouette readability, and clipping under the platform mask. Keep the foreground layers independent from the background so Icon Composer can render the dark, tinted and clear appearances.
2. Verify the current asset requirements against Apple's docs for the installed Xcode before wiring the assets. For iOS layered icons, use the supported version of Icon Composer or the existing asset-catalog workflow. Select the correct target and preserve variant-specific icons.
3. Integrate through the app's current source of truth, the `.icon` file or the asset catalog. Preserve unrelated configuration. Rebuild or inspect the resolved output to verify the supplied assets are actually selected.
4. Check the icon on device or simulator if available. Test small sizes (Spotlight, Settings, notifications) and every appearance variant. When a platform test is pending, name the missing check.

**Optional CWB tool.** SnapAI can generate a starting design if the user has a configured provider and wants to use it. Check the installed CLI help for options. Keep API keys out of the conversation, generated files, and logs. The same workflow works with supplied artwork or the user's preferred editor. [SnapAI](https://codewithbeto.dev/tools/snapai)

**Apple skills.** Pair with `image-gpt2` for artwork prompts and the `design-council` Final Gate before the icon ships.
