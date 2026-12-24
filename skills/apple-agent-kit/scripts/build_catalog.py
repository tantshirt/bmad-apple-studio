#!/usr/bin/env python3
# /// script
# requires-python = ">=3.10"
# ///
"""Rebuild references/catalog.md from Apple's live technology list.

Apple publishes every framework, service and tool at
https://developer.apple.com/documentation/technologies. This script reads the
JSON behind that page, maps each technology to the skills that cover it
(SKILL_MAP below), and writes one Markdown catalog grouped the way Apple groups
them. Run it after WWDC or when a new skill lands:

    uv run scripts/build_catalog.py            # fetch live
    uv run scripts/build_catalog.py --file t.json
"""
from __future__ import annotations

import argparse
import datetime as dt
import json
import sys
import urllib.request
from pathlib import Path

URL = "https://developer.apple.com/tutorials/data/documentation/technologies.json"
DOCS = "https://developer.apple.com/documentation/"

# Apple technology id (last part of its docs URL) -> skills that cover it.
# Skills from the install pack (Apple's Xcode 27 skills, dpearson2699, rshankras,
# appeeky, twostraws) and
# this module. Anything not listed is a gap: Kit answers from the docs MCP.
SKILL_MAP: dict[str, list[str]] = {
    "Accessibility": ["ios-accessibility", "accessibility-voiceover-specialist", "accessibility-dynamic-type-specialist", "accessibility-sufficient-contrast-specialist"],
    "AccessorySetupKit": ["accessorysetupkit", "core-bluetooth"],
    "ActivityKit": ["activitykit"],
    "AccessoryLiveActivities": ["activitykit"],
    "AdAttributionKit": ["adattributionkit"],
    "AdServices": ["apple-search-ads"],
    "AlarmKit": ["alarmkit"],
    "AppClip": ["app-clips"],
    "AppIntents": ["app-intents", "app-intents-specialist", "app-intents-whats-new-27", "siri-app-integration"],
    "AppIntentsTesting": ["app-intents", "siri-evaluations"],
    "AppMigrationKit": ["appmigrationkit"],
    "AppStoreServerAPI": ["storekit"],
    "AppStoreServerNotifications": ["storekit"],
    "AppStoreReceipts": ["storekit"],
    "AppTrackingTransparency": ["privacy-manifests", "permission-priming"],
    "ApplePencil": ["pencilkit"],
    "AudioAccessoryKit": ["audioaccessorykit"],
    "AuthenticationServices": ["authentication"],
    "AVFoundation": ["photokit", "avkit"],
    "AVKit": ["avkit"],
    "AVRouting": ["media-device-routing"],
    "BackgroundTasks": ["background-processing"],
    "BrowserEngineKit": ["browserenginekit"],
    "BundleResources": ["privacy-manifests"],
    "CallKit": ["callkit"],
    "CarPlay": ["carplay"],
    "Charts": ["swift-charts"],
    "CloudKit": ["cloudkit"],
    "Contacts": ["contacts-framework"],
    "ContactsUI": ["contacts-framework"],
    "CoreAI": ["coreai"],
    "CoreBluetooth": ["core-bluetooth"],
    "CoreData": ["core-data"],
    "CoreLocation": ["mapkit"],
    "CoreLocationUI": ["mapkit"],
    "CoreML": ["coreml", "apple-on-device-ai"],
    "CreateML": ["coreml"],
    "CoreMotion": ["core-motion"],
    "CoreNFC": ["core-nfc"],
    "CoreSpotlight": ["app-intents"],
    "CrashReportExtension": ["crashreportextension"],
    "CryptoKit": ["cryptokit"],
    "CryptoTokenKit": ["cryptotokenkit"],
    "DeclaredAgeRange": ["permissionkit"],
    "DeviceCheck": ["device-integrity"],
    "DockKit": ["dockkit"],
    "EnergyKit": ["energykit"],
    "Evaluations": ["evaluations"],
    "EventKit": ["eventkit"],
    "EventKitUI": ["eventkit"],
    "FinanceKit": ["financekit"],
    "FinanceKitUI": ["financekit"],
    "Foundation": ["swift-codable", "swift-formatstyle", "ios-networking"],
    "FoundationModels": ["apple-on-device-ai", "foundation-models-specialist"],
    "GameKit": ["gamekit"],
    "GeoToolbox": ["mapkit"],
    "GroupActivities": ["shareplay-activities"],
    "HealthKit": ["healthkit"],
    "HomeKit": ["homekit"],
    "Matter": ["homekit"],
    "MatterSupport": ["homekit"],
    "MapKit": ["mapkit"],
    "AppleMapsServerAPI": ["mapkit"],
    "MediaDevice": ["media-device-routing"],
    "MediaIntelligence": ["mediaintelligence"],
    "MediaIntents": ["mediaintents"],
    "MediaPlayer": ["musickit", "nowplaying"],
    "MetricKit": ["metrickit"],
    "MusicKit": ["musickit"],
    "MusicUnderstanding": ["musicunderstanding"],
    "NaturalLanguage": ["natural-language"],
    "Translation": ["natural-language", "translation-coordinator"],
    "Network": ["ios-networking"],
    "NowPlaying": ["nowplaying"],
    "Observation": ["swiftui-patterns"],
    "PaperKit": ["paperkit"],
    "PassKit": ["passkit"],
    "WalletPasses": ["passkit"],
    "WalletOrders": ["passkit"],
    "PDFKit": ["pdfkit"],
    "PencilKit": ["pencilkit"],
    "PermissionKit": ["permissionkit"],
    "PhotoKit": ["photokit"],
    "PhotosUI": ["photokit"],
    "PushKit": ["callkit", "push-notifications"],
    "ARKit": ["realitykit"],
    "RealityKit": ["realitykit"],
    "RelevanceKit": ["relevancekit"],
    "SceneKit": ["scenekit"],
    "ScreenCaptureKit": ["screencapturekit"],
    "Security": ["swift-security"],
    "LocalAuthentication": ["authentication"],
    "SensorKit": ["sensorkit"],
    "SiriEvaluations": ["siri-evaluations"],
    "SiriKit": ["app-intents", "siri-app-integration"],
    "Speech": ["speech-recognition"],
    "SpriteKit": ["spritekit"],
    "StoreKit": ["storekit", "cwb-monetization", "paywall-optimization"],
    "StoreKitTest": ["storekit"],
    "SuggestedActions": ["suggestedactions"],
    "Swift": ["swift-language", "swift-concurrency", "swift-api-design-guidelines"],
    "SwiftData": ["swiftdata", "cwb-local-first"],
    "SwiftUI": ["swiftui-specialist", "swiftui-whats-new-27", "swiftui-pro", "swiftui-patterns", "swiftui-navigation",
                "swiftui-layout-components", "swiftui-animation", "swiftui-gestures",
                "swiftui-liquid-glass", "swiftui-performance", "app-resizability"],
    "Symbols": ["sf-symbols"],
    "TabletopKit": ["tabletopkit"],
    "Testing": ["swift-testing", "modernize-tests"],
    "XCTest": ["swift-testing", "modernize-tests"],
    "XCUIAutomation": ["swift-testing", "device-interaction"],
    "TipKit": ["tipkit"],
    "TrustInsights": ["trustinsights"],
    "UIKit": ["swiftui-uikit-interop", "focus-engine", "app-resizability"],
    "AppKit": ["macos-tahoe-apis", "swiftui-uikit-interop"],
    "USDKit": ["usdkit"],
    "USD": ["usdkit"],
    "UserNotifications": ["push-notifications"],
    "UserNotificationsUI": ["push-notifications"],
    "Vision": ["vision-framework"],
    "VisionKit": ["vision-framework"],
    "visionOS": ["visionos"],
    "VisualIntelligence": ["app-intents"],
    "WatchKit": ["watchOS"],
    "watchOS-Apps": ["watchOS"],
    "WatchConnectivity": ["watchOS"],
    "WeatherKit": ["weatherkit"],
    "WeatherKitRESTAPI": ["weatherkit"],
    "WebKit": ["swiftui-webkit"],
    "WidgetKit": ["widgetkit"],
    "Xcode": ["debugging-instruments", "xctrace", "audit-xcode-security-settings", "ios-simulator", "device-interaction", "local-build"],
    "Xcode-Cloud": ["local-build"],
    "AppStoreConnectAPI": ["asc (CLI)"],
}


def load(file: str | None) -> dict:
    if file:
        return json.loads(Path(file).read_text())
    with urllib.request.urlopen(URL, timeout=30) as response:
        return json.load(response)


def abstract(refs: dict, ident: str) -> str:
    text = "".join(part.get("text", "") for part in (refs.get(ident, {}).get("abstract") or []))
    return " ".join(text.split()).replace("|", "/")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--file", help="local copy of technologies.json")
    parser.add_argument("--out", default=str(Path(__file__).resolve().parent.parent / "references" / "catalog.md"))
    args = parser.parse_args()

    data = load(args.file)
    refs = data.get("references", {})
    lines: list[str] = []
    total = covered = 0
    for section in data["sections"]:
        for group in section.get("groups", []):
            name = group.get("name", "Other")
            if name in {"Release Notes", "Technology Overviews", "Sample Code"}:
                continue
            rows = []
            for tech in group.get("technologies", []):
                ident = tech.get("destination", {}).get("identifier", "")
                tid = ident.rsplit("/", 1)[-1] if ident else ""
                title = tech.get("title", tid)
                deprecated = "Deprecated" in tech.get("tags", [])
                skills = SKILL_MAP.get(tid, [])
                total += 1
                covered += bool(skills)
                skill_text = ", ".join(f"`{s}`" for s in skills) if skills else "gap: docs MCP"
                flag = " (deprecated)" if deprecated else ""
                rows.append(f"| [{title}]({DOCS}{tid}){flag} | {abstract(refs, ident)} | {skill_text} |")
            if rows:
                lines += [f"\n## {name}\n", "| Technology | What it does | Skills |", "|---|---|---|", *rows]

    header = [
        "# Apple technology catalog",
        "",
        f"Generated {dt.date.today().isoformat()} from {URL} by `scripts/build_catalog.py`. Do not edit by hand: change SKILL_MAP and rerun.",
        "",
        f"{total} technologies, {covered} with a skill. A `gap` row means no skill covers it yet: answer from the docs MCP (Xcode `DocumentationSearch`, or `apple-docs` / sosumi) and say so.",
    ]
    Path(args.out).write_text("\n".join(header + lines) + "\n")
    print(f"wrote {args.out}: {total} technologies, {covered} mapped")
    return 0


if __name__ == "__main__":
    sys.exit(main())
