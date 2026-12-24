# Apple technology catalog

Generated 2026-12-24 from https://developer.apple.com/tutorials/data/documentation/technologies.json by `scripts/build_catalog.py`. Do not edit by hand: change SKILL_MAP and rerun.

401 technologies, 129 with a skill. A `gap` row means no skill covers it yet: answer from the docs MCP (Xcode `DocumentationSearch`, or `apple-docs` / sosumi) and say so.

## App Frameworks

| Technology | What it does | Skills |
|---|---|---|
| [Accessibility](https://developer.apple.com/documentation/Accessibility) | Make your apps accessible to everyone who uses Apple devices. | `ios-accessibility`, `accessibility-voiceover-specialist`, `accessibility-dynamic-type-specialist`, `accessibility-sufficient-contrast-specialist` |
| [Accessory Notifications](https://developer.apple.com/documentation/AccessoryNotifications) | Receive forwarded iOS system notifications on an accessory that you develop. | gap: docs MCP |
| [Accessory Live Activities](https://developer.apple.com/documentation/AccessoryLiveActivities) | Forward Live Activity alerts from iPhone to an accessory you develop. | `activitykit` |
| [Account Data Transfer](https://developer.apple.com/documentation/AccountDataTransfer) | Download App Store information, app install, and push notification activity on behalf of people who use your app. | gap: docs MCP |
| [ActivityKit](https://developer.apple.com/documentation/ActivityKit) | Share live updates from your app as Live Activities that appear in the Dynamic Island and other highly visible locations. | `activitykit` |
| [AlarmKit](https://developer.apple.com/documentation/AlarmKit) | Schedule prominent alarms and countdowns to help people manage their time. | `alarmkit` |
| [App Clips](https://developer.apple.com/documentation/AppClip) | Create a lightweight, in-the-moment experience or demo version for your app that’s instantly available. | `app-clips` |
| [App Data Transfer](https://developer.apple.com/documentation/AppDataTransfer) | Download App Store information and app-install activity about your app. | gap: docs MCP |
| [AppKit](https://developer.apple.com/documentation/AppKit) | Construct and manage a graphical, event-driven user interface for your macOS app. | `macos-tahoe-apis`, `swiftui-uikit-interop` |
| [App License Delivery SDK](https://developer.apple.com/documentation/AppLicenseDeliverySDK) | Secure the installation of alternative distribution apps on iOS or iPadOS devices by vending licenses from your web server. | gap: docs MCP |
| [Automatic Sign-In API](https://developer.apple.com/documentation/AutomaticSignInAPI) | Manage sign-in tokens from your web server that facilitate single sign-on across the devices of your media-streaming service customers. | gap: docs MCP |
| [Bundle Resources](https://developer.apple.com/documentation/BundleResources) | Resources located in an app, framework, or plugin bundle. | `privacy-manifests` |
| [Core Foundation](https://developer.apple.com/documentation/CoreFoundation) | Access low-level functions, primitive data types, and various collection types that are bridged seamlessly with the Foundation framework. | gap: docs MCP |
| [Declared Age Range](https://developer.apple.com/documentation/DeclaredAgeRange) | Create age-appropriate experiences in your app by asking people to share their age range. | `permissionkit` |
| [Distributed](https://developer.apple.com/documentation/Distributed) | Build systems that run distributed code across multiple processes and devices. | gap: docs MCP |
| [EnergyKit](https://developer.apple.com/documentation/EnergyKit) | Provide grid forecasts and energy insights to help people optimize their electricity usage. | `energykit` |
| [Evaluations](https://developer.apple.com/documentation/Evaluations) | Measure the quality of your app’s intelligence-powered features. | `evaluations` |
| [Foundation](https://developer.apple.com/documentation/Foundation) | Access essential data types, collections, and operating-system services to define the base layer of functionality for your app. | `swift-codable`, `swift-formatstyle`, `ios-networking` |
| [Foundation Models](https://developer.apple.com/documentation/FoundationModels) | Perform tasks with models that specialize in language understanding, structured output, and tool calling. | `apple-on-device-ai`, `foundation-models-specialist` |
| [GeoToolbox](https://developer.apple.com/documentation/GeoToolbox) | Determine place descriptor information for map coordinates. | `mapkit` |
| [HomeExtensions](https://developer.apple.com/documentation/HomeExtensions) | Add custom UI to the Home app, to configure and control accessories. | gap: docs MCP |
| [hvf](https://developer.apple.com/documentation/hvf) | Render Hierarchical Variable Font (HVF) glyph outlines, and support font editors and related tools. | gap: docs MCP |
| [Mac Catalyst](https://developer.apple.com/documentation/mac-catalyst) | Create a version of your iPad app that users can run on a Mac device. | gap: docs MCP |
| [LinkSecurity](https://developer.apple.com/documentation/LinkSecurity) | Flag web URLs that require additional security handling, and check a web URL’s flagged status. | gap: docs MCP |
| [ManagedApp](https://developer.apple.com/documentation/ManagedApp) | Customize your app for managed deployments by providing configurable features that rely on secure access to secrets and data that an administrator provisions. | gap: docs MCP |
| [Music Understanding](https://developer.apple.com/documentation/MusicUnderstanding) | Analyze audio content and extract music information. | `musicunderstanding` |
| [Objective-C Runtime](https://developer.apple.com/documentation/ObjectiveC) | Gain low-level access to the Objective-C runtime and the Objective-C root types. | gap: docs MCP |
| [Observation](https://developer.apple.com/documentation/Observation) | Make responsive apps that update the presentation when underlying data changes. | `swiftui-patterns` |
| [PaperKit](https://developer.apple.com/documentation/PaperKit) | Add drawings, shapes, and a consistent markup experience to your app. | `paperkit` |
| [PermissionKit](https://developer.apple.com/documentation/PermissionKit) | Create communication experiences between a child and their parent or guardian. | `permissionkit` |
| [RegexBuilder](https://developer.apple.com/documentation/RegexBuilder) | Use an expressive domain-specific language to build regular expressions, for operations like searching and replacing in text. | gap: docs MCP |
| [RelevanceKit](https://developer.apple.com/documentation/RelevanceKit) | Provide on-device intelligence with contextual clues that increase your widget’s visibility on Apple Watch. | `relevancekit` |
| [Siri Evaluations](https://developer.apple.com/documentation/SiriEvaluations) | Evaluate how well Siri engages your app’s intents and entities by running scripted conversations and checking what Siri does. | `siri-evaluations` |
| [Spatial Preview](https://developer.apple.com/documentation/SpatialPreview) | Preview spatial content from a macOS app on a connected visionOS device. | gap: docs MCP |
| [StateReporting](https://developer.apple.com/documentation/StateReporting) | Communicate your app’s state to the system to improve diagnostic actionability. | gap: docs MCP |
| [Swift](https://developer.apple.com/documentation/Swift) | Build apps using a powerful open language. | `swift-language`, `swift-concurrency`, `swift-api-design-guidelines` |
| [SwiftData](https://developer.apple.com/documentation/SwiftData) | Write your model code declaratively to add managed persistence and efficient model fetching. | `swiftdata`, `cwb-local-first` |
| [SwiftUI](https://developer.apple.com/documentation/SwiftUI) | Declare the user interface and behavior for your app on every platform. | `swiftui-specialist`, `swiftui-whats-new-27`, `swiftui-pro`, `swiftui-patterns`, `swiftui-navigation`, `swiftui-layout-components`, `swiftui-animation`, `swiftui-gestures`, `swiftui-liquid-glass`, `swiftui-performance`, `app-resizability` |
| [Symbols](https://developer.apple.com/documentation/Symbols) | Apply universal animations to symbol-based images. | `sf-symbols` |
| [TranslationUIProvider](https://developer.apple.com/documentation/TranslationUIProvider) | Provide UI for translations of text people select. | gap: docs MCP |
| [Trust Insights](https://developer.apple.com/documentation/TrustInsights) | Evaluate transactions for potential coercive activity while preserving people’s privacy. | `trustinsights` |
| [TVML](https://developer.apple.com/documentation/TVML) | Use Apple TV Markup Language to create individual pages inside of a client-server app. | gap: docs MCP |
| [TVMLKit JS](https://developer.apple.com/documentation/tvmljs) (deprecated) | Create tvOS client-server apps using web technologies to stream media and respond to events. | gap: docs MCP |
| [TVMLKit](https://developer.apple.com/documentation/TVMLKit) (deprecated) | Create client-server apps by incorporating JavaScript and TVML files in your binary app. | gap: docs MCP |
| [TVUIKit](https://developer.apple.com/documentation/TVUIKit) | Show common user interface elements from Apple TV in your native app. | gap: docs MCP |
| [UIKit](https://developer.apple.com/documentation/UIKit) | Construct and manage a graphical, event-driven user interface for your iOS, iPadOS, or tvOS app. | `swiftui-uikit-interop`, `focus-engine`, `app-resizability` |
| [USDKit](https://developer.apple.com/documentation/USDKit) | Author, compose, and manipulate Universal Scene Description content from Swift. | `usdkit` |
| [VisionEntitlementServices](https://developer.apple.com/documentation/VisionEntitlementServices) | Inspect an app’s visionOS Enterprise license state and its approved managed entitlements. | gap: docs MCP |
| [visionOS](https://developer.apple.com/documentation/visionOS) | Create a new universe of apps and games for Apple Vision Pro. | `visionos` |
| [Visual Intelligence](https://developer.apple.com/documentation/VisualIntelligence) | Include your app’s content in search results that visual intelligence provides. | `app-intents` |
| [WatchKit](https://developer.apple.com/documentation/WatchKit) | Build watchOS apps that use features the app delegate monitors or controls, such as background tasks and extended runtime sessions. | `watchOS` |
| [watchOS apps](https://developer.apple.com/documentation/watchOS-Apps) | Build watchOS apps that combine complications, notifications, and Siri to create a personal experience on Apple Watch. | `watchOS` |
| [Wi-Fi Aware](https://developer.apple.com/documentation/WiFiAware) | Securely pair and connect to external devices over peer-to-peer Wi-Fi. | gap: docs MCP |

## App Services

| Technology | What it does | Skills |
|---|---|---|
| [Accounts](https://developer.apple.com/documentation/Accounts) | Help users access and manage their external accounts from within your app, without requiring them to enter login credentials. | gap: docs MCP |
| [AdAttributionKit](https://developer.apple.com/documentation/AdAttributionKit) | Present, process, and register postbacks for in-app ads in the App Store and alternative app marketplaces. | `adattributionkit` |
| [Address Book](https://developer.apple.com/documentation/AddressBook) | Access the centralized database for storing users’ contacts. | gap: docs MCP |
| [Address Book UI](https://developer.apple.com/documentation/AddressBookUI) | Access users’ contacts and display them in a graphical interface. | gap: docs MCP |
| [AdServices](https://developer.apple.com/documentation/AdServices) | Attribute app-download campaigns that originate from the App Store on iOS devices. | `apple-search-ads` |
| [AdSupport](https://developer.apple.com/documentation/AdSupport) | Provide apps with access to an advertising identifier. | gap: docs MCP |
| [Advanced Commerce API](https://developer.apple.com/documentation/AdvancedCommerceAPI) | Support Apple In-App Purchases through the App Store for exceptionally large catalogs of custom one-time purchases, subscriptions, and subscriptions with optional add-ons. | gap: docs MCP |
| [Apple Maps Server API](https://developer.apple.com/documentation/AppleMapsServerAPI) | Reduce API calls and conserve device power by streamlining your app’s georelated searches. | `mapkit` |
| [Apple Pencil](https://developer.apple.com/documentation/ApplePencil) | Enhance your iPad app’s user experience by supporting drawing, handwriting, and other features of Apple Pencil. | `pencilkit` |
| [Application Services](https://developer.apple.com/documentation/applicationservices) | Perform common application tasks. | gap: docs MCP |
| [App Intents](https://developer.apple.com/documentation/AppIntents) | Make content and actions discoverable by Apple Intelligence and support system experiences like Siri, Spotlight, Shortcuts, and widgets. | `app-intents`, `app-intents-specialist`, `app-intents-whats-new-27`, `siri-app-integration` |
| [Apple School Manager and Apple Business APIs](https://developer.apple.com/documentation/apple-school-and-business-manager-api) | Automate device management actions and access data about devices that enroll using Automated Device Enrollment with the Apple School Manager and Apple Business APIs. | gap: docs MCP |
| [AppMigrationKit](https://developer.apple.com/documentation/AppMigrationKit) | Perform a one-time transfer of your app’s on-device data to or from a device running another platform. | `appmigrationkit` |
| [App Store Receipts](https://developer.apple.com/documentation/AppStoreReceipts) | Validate app and In-App Purchase receipts with the App Store. | `storekit` |
| [App Store Server API](https://developer.apple.com/documentation/AppStoreServerAPI) | Manage your customers’ App Store transactions from your server. | `storekit` |
| [App Store Server Notifications](https://developer.apple.com/documentation/AppStoreServerNotifications) | Monitor In-App Purchase events in real time and learn of unreported external purchase tokens, with server notifications from the App Store. | `storekit` |
| [Assignables](https://developer.apple.com/documentation/Assignables) | A framework that contains wrappers for a PDF to allow creation of an assessment and student work on that assessment. | gap: docs MCP |
| [AudioAccessoryKit](https://developer.apple.com/documentation/AudioAccessoryKit) | Support audio features like automatic audio switching. | `audioaccessorykit` |
| [Automatic Assessment Configuration](https://developer.apple.com/documentation/AutomaticAssessmentConfiguration) | Enter single-app mode and prevent students from accessing specific system features while taking an exam. | gap: docs MCP |
| [Automated Device Enrollment](https://developer.apple.com/documentation/AutomatedDeviceEnrollment) | Allow users of third-party MDM apps to add macOS and iOS devices to their organization. | gap: docs MCP |
| [Background Tasks](https://developer.apple.com/documentation/BackgroundTasks) | Support background processing in your app by wrapping your app’s most critical work in framework-provided tasks. | `background-processing` |
| [Background Assets](https://developer.apple.com/documentation/BackgroundAssets) | Improve or eliminate the time people wait while your app downloads assets. | gap: docs MCP |
| [BrowserKit](https://developer.apple.com/documentation/BrowserKit) | Transfer browser data to another browser or check a device’s eligibility to use an alternative browser engine. | gap: docs MCP |
| [CallKit](https://developer.apple.com/documentation/CallKit) | Display the system-calling UI for your app’s VoIP services, and coordinate your calling services with other apps and the system. | `callkit` |
| [CareKit](https://developer.apple.com/documentation/carekit) |  | gap: docs MCP |
| [CarPlay](https://developer.apple.com/documentation/CarPlay) | Deliver your iOS app’s audio, video, messaging, VoIP calling, navigation, or other features in CarPlay environments. | `carplay` |
| [CarKey](https://developer.apple.com/documentation/CarKey) | Access the remote keyless features of configured vehicles in the Wallet app. | gap: docs MCP |
| [Swift Charts](https://developer.apple.com/documentation/Charts) | Construct and customize charts on every Apple platform. | `swift-charts` |
| [ClassKit](https://developer.apple.com/documentation/ClassKit) | Enable teachers to assign activities from your app’s content and to view student progress. | gap: docs MCP |
| [ClassKit Catalog API](https://developer.apple.com/documentation/ClassKitCatalogAPI) | Declare the activities supported by your educational app through a web interface. | gap: docs MCP |
| [ClassKit UI](https://developer.apple.com/documentation/ClassKitUI) | Display views that enable students to submit and withdraw assigned documents in your app. | gap: docs MCP |
| [ClockKit](https://developer.apple.com/documentation/ClockKit) | Display app-specific data on the clock face. | gap: docs MCP |
| [CloudKit](https://developer.apple.com/documentation/CloudKit) | Store structured app and user data in iCloud containers that all users of your app can share. | `cloudkit` |
| [Combine](https://developer.apple.com/documentation/Combine) | Customize handling of asynchronous events by combining event-processing operators. | gap: docs MCP |
| [Contacts](https://developer.apple.com/documentation/Contacts) | Access the user’s contacts, and format and localize contact information. | `contacts-framework` |
| [ContactProvider](https://developer.apple.com/documentation/ContactProvider) | Provide contacts managed by your app to the system-wide Contacts ecosystem. | gap: docs MCP |
| [Contacts UI](https://developer.apple.com/documentation/ContactsUI) | Provide an interface that allows people to display information about their contacts. | `contacts-framework` |
| [Core AI](https://developer.apple.com/documentation/CoreAI) | Run AI models in your app on Apple silicon. | `coreai` |
| [Core Data](https://developer.apple.com/documentation/CoreData) | Persist or cache data on a single device, or sync data to multiple devices with CloudKit. | `core-data` |
| [Core Location](https://developer.apple.com/documentation/CoreLocation) | Obtain the geographic location and orientation of a device. | `mapkit` |
| [Core Location UI](https://developer.apple.com/documentation/CoreLocationUI) | Streamline access to users’ location data through a standard, secure UI. | `mapkit` |
| [Core ML](https://developer.apple.com/documentation/CoreML) | Integrate machine learning models into your app. | `coreml`, `apple-on-device-ai` |
| [Core Motion](https://developer.apple.com/documentation/CoreMotion) | Process accelerometer, gyroscope, pedometer, and environment-related events. | `core-motion` |
| [Core Spotlight](https://developer.apple.com/documentation/CoreSpotlight) | Add search capabilities to your app, and index your content so people can find it from Spotlight and Safari. | `app-intents` |
| [Core Text](https://developer.apple.com/documentation/CoreText) | Create text layouts, optimize font handling, and access font metrics and glyph data. | gap: docs MCP |
| [Core Transferable](https://developer.apple.com/documentation/CoreTransferable) | Declare a transfer representation for your model types to participate in system sharing and data transfer operations. | gap: docs MCP |
| [CrashReportExtension](https://developer.apple.com/documentation/CrashReportExtension) | Inspect crashed processes to create crash reports. | `crashreportextension` |
| [Create ML](https://developer.apple.com/documentation/CreateML) | Create machine learning models for use in your app. | `coreml` |
| [Create ML Components](https://developer.apple.com/documentation/CreateMLComponents) | Create more customizable machine learning models in your app. | gap: docs MCP |
| [DataDetection](https://developer.apple.com/documentation/DataDetection) | Access and utilize common types of data that the data detection system matches. | gap: docs MCP |
| [Device Activity](https://developer.apple.com/documentation/DeviceActivity) | Monitor device activity with your app extension while maintaining privacy. | gap: docs MCP |
| [DeviceCheck](https://developer.apple.com/documentation/DeviceCheck) | Reduce fraudulent use of your services by managing device state and asserting app integrity. | `device-integrity` |
| [DockKit](https://developer.apple.com/documentation/DockKit) | Interact with accessories that track subjects on camera as they move around. | `dockkit` |
| [EventKit](https://developer.apple.com/documentation/EventKit) | Create, view, and edit calendar and reminder events. | `eventkit` |
| [EventKit UI](https://developer.apple.com/documentation/EventKitUI) | Display an interface for viewing, selecting, and editing calendar events and reminders. | `eventkit` |
| [ExtensionFoundation](https://developer.apple.com/documentation/ExtensionFoundation) | Create executable bundles to extend the functionality of other apps. | gap: docs MCP |
| [ExtensionKit](https://developer.apple.com/documentation/ExtensionKit) | Make custom UI from an app extension available in a host app, and manage the list of enabled and disabled app extensions. | gap: docs MCP |
| [External Purchase Server API](https://developer.apple.com/documentation/ExternalPurchaseServerAPI) | Send and manage reports you send to Apple for tokens you receive when your app provides external purchases for digital goods and services. | gap: docs MCP |
| [Family Controls](https://developer.apple.com/documentation/FamilyControls) | Authorize your app to provide parental controls on a device. | gap: docs MCP |
| [File Provider](https://developer.apple.com/documentation/FileProvider) | An extension other apps use to access files and folders managed by your app and synced with a remote storage. | gap: docs MCP |
| [File Provider UI](https://developer.apple.com/documentation/FileProviderUI) | Add actions to the document browser’s context menu. | gap: docs MCP |
| [FinanceKit](https://developer.apple.com/documentation/FinanceKit) | Access financial data and interact with Apple Card, Apple Cash, and orders in Wallet. | `financekit` |
| [FinanceKitUI](https://developer.apple.com/documentation/FinanceKitUI) | Add orders to Apple Wallet. | `financekit` |
| [HealthKit](https://developer.apple.com/documentation/HealthKit) | Access and share health and fitness data while maintaining the user’s privacy and control. | `healthkit` |
| [HomeKit](https://developer.apple.com/documentation/HomeKit) | Configure, control, and communicate with home automation accessories. | `homekit` |
| [iAd](https://developer.apple.com/documentation/iAd) | The Apple Search Ads iAd Attribution API is a legacy framework for attributing app data that originates from Apple Search Ads campaigns on iOS devices. | gap: docs MCP |
| [IdentityDocumentServices](https://developer.apple.com/documentation/IdentityDocumentServices) | Share mobile documents using the Digital Credentials API. | gap: docs MCP |
| [IdentityDocumentServicesUI](https://developer.apple.com/documentation/IdentityDocumentServicesUI) | Provide an interface so people can present mobile documents. | gap: docs MCP |
| [Creator Studio Document Exporting API](https://developer.apple.com/documentation/CreatorStudioDocumentExportingAPI) | Convert documents to other formats, such as Portable Document Format (PDF), by using a web API. | gap: docs MCP |
| [JavaScriptCore](https://developer.apple.com/documentation/JavaScriptCore) | Evaluate JavaScript programs from within an app, and support JavaScript scripting of your app. | gap: docs MCP |
| [Journaling Suggestions](https://developer.apple.com/documentation/JournalingSuggestions) | Display a set of recent, personal events that inspire someone to contribute to your app’s creative workflow. | gap: docs MCP |
| [Keynote Interchange Format](https://developer.apple.com/documentation/KeynoteInterchangeFormat) | Read and write Keynote presentations using a JSON-based file format. | gap: docs MCP |
| [LiveCommunicationKit](https://developer.apple.com/documentation/LiveCommunicationKit) | Initiate and handle VoIP and cellular conversations, coordinate them with other communication apps and the system, and get ready to be a default calling or dialer app. | gap: docs MCP |
| [MailKit](https://developer.apple.com/documentation/MailKit) | Secure, customize, and act on email messages that users send and receive. | gap: docs MCP |
| [Managed Settings](https://developer.apple.com/documentation/ManagedSettings) | Access and change settings with your app while maintaining user privacy and control. | gap: docs MCP |
| [Managed App Distribution](https://developer.apple.com/documentation/ManagedAppDistribution) | Manage the distribution of apps within an organization. | gap: docs MCP |
| [Managed Settings UI](https://developer.apple.com/documentation/ManagedSettingsUI) | Define and configure the appearance of shielding views. | gap: docs MCP |
| [MapKit](https://developer.apple.com/documentation/MapKit) | Display map or satellite imagery within your app, call out points of interest, and determine placemark information for map coordinates. | `mapkit` |
| [MarketplaceKit](https://developer.apple.com/documentation/MarketplaceKit) | Create an alternative app marketplace, distribute your app on an alternative app marketplace, or distribute your app from your website. | gap: docs MCP |
| [Matter](https://developer.apple.com/documentation/Matter) | Communicate with and control smart home devices from a variety of manufacturers. | `homekit` |
| [MatterSupport](https://developer.apple.com/documentation/MatterSupport) | Coordinate and control compatible smart home accessories. | `homekit` |
| [Media Intents](https://developer.apple.com/documentation/MediaIntents) | Enable people to use Siri to find and play media from your app. | `mediaintents` |
| [Messages](https://developer.apple.com/documentation/Messages) | Create app extensions that allow users to send text, stickers, media files, and interactive messages. | gap: docs MCP |
| [Message UI](https://developer.apple.com/documentation/MessageUI) | Create a user interface for composing email and text messages, so users can edit and send messages without leaving your app. | gap: docs MCP |
| [Multipeer Connectivity](https://developer.apple.com/documentation/MultipeerConnectivity) | Support peer-to-peer connectivity and the discovery of nearby devices. | gap: docs MCP |
| [Natural Language](https://developer.apple.com/documentation/NaturalLanguage) | Analyze natural language text and deduce its language-specific metadata. | `natural-language` |
| [Notification Center](https://developer.apple.com/documentation/NotificationCenter) | Create and manage widgets for the Today view. | gap: docs MCP |
| [PassKit (Apple Pay and Wallet)](https://developer.apple.com/documentation/PassKit) | Process Apple Pay payments in your app, and create and distribute passes for the Wallet app. | `passkit` |
| [Preference Panes](https://developer.apple.com/documentation/PreferencePanes) | Integrate your app’s custom preferences into the System Preferences app. | gap: docs MCP |
| [Private Cloud Compute Security Guide](https://developer.apple.com/documentation/) |  | gap: docs MCP |
| [Proximity Reader](https://developer.apple.com/documentation/ProximityReader) | Accept contactless payments, read identity documents and loyalty passes, and engage customers in store using your iPhone. | gap: docs MCP |
| [PushKit](https://developer.apple.com/documentation/PushKit) | Respond to push notifications related to your app’s complications, file providers, and VoIP services. | `callkit`, `push-notifications` |
| [Push to Talk](https://developer.apple.com/documentation/PushToTalk) | Display the system user interface for your app’s Push to Talk services. | gap: docs MCP |
| [Quick Look](https://developer.apple.com/documentation/QuickLook) | Create previews of files to use inside your app, or perform simple edits on previews. | gap: docs MCP |
| [QuickLook UI](https://developer.apple.com/documentation/QuickLookUI) | Create previews of files to use inside your macOS app. | gap: docs MCP |
| [ResearchKit](https://developer.apple.com/documentation/ResearchKit) |  | gap: docs MCP |
| [Retention Messaging API](https://developer.apple.com/documentation/RetentionMessaging) | Provide a reason for customers to stay subscribed with a preconfigured message that you can choose in real time, appropriate to the product and locale. | gap: docs MCP |
| [Roster API](https://developer.apple.com/documentation/RosterAPI) | Read information about people and classes from an Apple School Manager organization. | gap: docs MCP |
| [Safari Services](https://developer.apple.com/documentation/SafariServices) | Enable web views and services in your app. | gap: docs MCP |
| [SecureElementCredential](https://developer.apple.com/documentation/SecureElementCredential) | Allow access to credentials inside the Secure Element on device. | gap: docs MCP |
| [Sensitive Content Analysis](https://developer.apple.com/documentation/SensitiveContentAnalysis) | Provide a safer experience in your app by detecting and alerting people to sensitive content in images and videos before displaying them. | gap: docs MCP |
| [ServicesAccountLinking](https://developer.apple.com/documentation/ServicesAccountLinking) | Link reseller accounts with Apple Media & Purchases accounts. | gap: docs MCP |
| [Shared with You](https://developer.apple.com/documentation/SharedWithYou) | Surface shared content and collaborate in your app. | gap: docs MCP |
| [SiriKit](https://developer.apple.com/documentation/SiriKit) | Empower users to interact with their devices through voice, intelligent suggestions, and personalized workflows. | `app-intents`, `siri-app-integration` |
| [SKAdNetwork for Web Ads](https://developer.apple.com/documentation/SKAdNetworkforWebAds) | Attribute app-install campaigns that originate on the web. | gap: docs MCP |
| [SMS and Call Reporting](https://developer.apple.com/documentation/IdentityLookup) | Create app extensions to manage and report unwanted SMS messages and spam calls. | gap: docs MCP |
| [Social](https://developer.apple.com/documentation/Social) | Post content to supported social networking services, using standard system interfaces. | gap: docs MCP |
| [Speech](https://developer.apple.com/documentation/Speech) | Perform speech recognition on live or prerecorded audio, and receive transcriptions, alternative interpretations, and confidence levels of the results. | `speech-recognition` |
| [StoreKit](https://developer.apple.com/documentation/StoreKit) | Support Apple In-App Purchases and interactions with the App Store. | `storekit`, `cwb-monetization`, `paywall-optimization` |
| [Suggested Actions](https://developer.apple.com/documentation/SuggestedActions) | Offer quick actions next to messages in your messaging app, based on context you provide. | `suggestedactions` |
| [Tabular Data](https://developer.apple.com/documentation/TabularData) | Import, organize, and prepare a table of data to train a machine learning model. | gap: docs MCP |
| [TelephonyMessagingKit](https://developer.apple.com/documentation/TelephonyMessagingKit) | Send and receive standards-based messages over cellular networks. | gap: docs MCP |
| [TipKit](https://developer.apple.com/documentation/TipKit) | Display tips that help people discover features in your app. | `tipkit` |
| [Translation](https://developer.apple.com/documentation/Translation) | Translate text in your app from one language to another. | `natural-language`, `translation-coordinator` |
| [TV Services](https://developer.apple.com/documentation/TVServices) | Display content and descriptions, provide channel guides, and support multiple users on Apple TV. | gap: docs MCP |
| [User Notifications](https://developer.apple.com/documentation/UserNotifications) | Push user-facing notifications to the user’s device from a server, or generate them locally from your app. | `push-notifications` |
| [User Notifications UI](https://developer.apple.com/documentation/UserNotificationsUI) | Customize the interface that displays local and remote notifications. | `push-notifications` |
| [Wallet Orders](https://developer.apple.com/documentation/WalletOrders) | Create, distribute, and update orders in Wallet. | `passkit` |
| [Wallet Passes](https://developer.apple.com/documentation/WalletPasses) | Create, distribute, and update passes for the Wallet app. | `passkit` |
| [Watch Connectivity](https://developer.apple.com/documentation/WatchConnectivity) | Implement two-way communication between an iOS app and its paired watchOS app. | `watchOS` |
| [WeatherKit](https://developer.apple.com/documentation/WeatherKit) | Deliver weather conditions and alerts to your users. | `weatherkit` |
| [WeatherKit REST API](https://developer.apple.com/documentation/WeatherKitRESTAPI) | Obtain historical, current, and predictive weather for your app or service. | `weatherkit` |
| [WebKit](https://developer.apple.com/documentation/WebKit) | Integrate web content seamlessly into your app, and customize content interactions to meet your app’s needs. | `swiftui-webkit` |
| [WidgetKit](https://developer.apple.com/documentation/WidgetKit) | Extend the reach of your app by creating widgets, watch complications, Live Activities, and controls. | `widgetkit` |
| [WirelessInsights](https://developer.apple.com/documentation/WirelessInsights) | Receive notifications for anticipated changes in cellular data service conditions. | gap: docs MCP |
| [WorkoutKit](https://developer.apple.com/documentation/WorkoutKit) | Create, preview, and sync workout compositions to the Workout app. | gap: docs MCP |
| [Vision](https://developer.apple.com/documentation/Vision) | Analyze image and video content in your app using computer vision algorithms for object detection, text recognition, and image segmentation. | `vision-framework` |
| [VisionKit](https://developer.apple.com/documentation/VisionKit) | Identify and extract information in the environment using the device’s camera, or in images that your app displays. | `vision-framework` |
| [SafetyKit](https://developer.apple.com/documentation/SafetyKit) | Detect and respond to car crash events in your app. | gap: docs MCP |

## Developer Tools

| Technology | What it does | Skills |
|---|---|---|
| [Analytics Reports](https://developer.apple.com/documentation/analytics-reports) | A list of app development reports, their field descriptions, and glossaries. | gap: docs MCP |
| [App Intents Testing](https://developer.apple.com/documentation/AppIntentsTesting) | Test your app intents, entities, queries, and integration with system features like Siri or Spotlight. | `app-intents`, `siri-evaluations` |
| [Automator](https://developer.apple.com/documentation/Automator) | Develop actions that the Automator app can load and run. View, edit, and run Automator workflows in your app. | gap: docs MCP |
| [Developer Tools Support](https://developer.apple.com/documentation/DeveloperToolsSupport) | Expose custom views and modifiers in the Xcode library. | gap: docs MCP |
| [DocC](https://developer.apple.com/documentation/docc) |  | gap: docs MCP |
| [Enterprise Program API](https://developer.apple.com/documentation/EnterpriseProgramAPI) | Automate the tasks you perform on the Apple Developer website. | gap: docs MCP |
| [Installer JS](https://developer.apple.com/documentation/installer_js) | Manage and customize the installation and distribution experience. | gap: docs MCP |
| [PackageDescription](https://developer.apple.com/documentation/PackageDescription) | Create reusable code, organize it in a lightweight way, and share it across your projects and with other developers. | gap: docs MCP |
| [Playground Bluetooth](https://developer.apple.com/documentation/playgroundbluetooth) | Display and manage connections to Bluetooth peripherals in Swift Playgrounds. | gap: docs MCP |
| [Playground Support](https://developer.apple.com/documentation/playgroundsupport) | Share playground data, manage live views, and control the execution of a playground. | gap: docs MCP |
| [Reality Composer Pro](https://developer.apple.com/documentation/RealityComposerPro) | Build, design, and orchestrate 3D content for your RealityKit apps. | gap: docs MCP |
| [Safari Developer Features](https://developer.apple.com/documentation/safari-developer-tools) | Inspect, debug, and test web content in Safari, in other apps, and on other devices including iPhone and iPad. | gap: docs MCP |
| [Scripting Bridge](https://developer.apple.com/documentation/ScriptingBridge) | Automate scriptable apps by sending and receiving Apple events. | gap: docs MCP |
| [ShaderGraph](https://developer.apple.com/documentation/ShaderGraph) | Create custom materials and effects for 3D content in Reality Composer Pro. | gap: docs MCP |
| [StoreKit Test](https://developer.apple.com/documentation/StoreKitTest) | Create and automate tests in Xcode for your app’s subscription and Apple In-App Purchase transactions, and SKAdNetwork implementations. | `storekit` |
| [Swift Playgrounds](https://developer.apple.com/documentation/swift-playgrounds) | Learn to write apps, repurpose sample code, create, and share learning experiences in Swift Playgrounds. | gap: docs MCP |
| [Synchronization](https://developer.apple.com/documentation/Synchronization) | Build synchronization constructs using low-level, primitive operations. | gap: docs MCP |
| [Technotes](https://developer.apple.com/documentation/Technotes) | Learn about specific development topics through these in-depth technical articles. | gap: docs MCP |
| [Swift Testing](https://developer.apple.com/documentation/Testing) | Create and run tests for your Swift packages and Xcode projects. | `swift-testing`, `modernize-tests` |
| [Xcode](https://developer.apple.com/documentation/Xcode) | Build, test, and submit your app with Apple’s integrated development environment. | `debugging-instruments`, `xctrace`, `audit-xcode-security-settings`, `ios-simulator`, `device-interaction`, `local-build` |
| [Swift packages](https://developer.apple.com/documentation/swift-packages) | Create reusable code, organize it in a lightweight way, and share it across Xcode projects and with other developers. | gap: docs MCP |
| [Xcode Cloud](https://developer.apple.com/documentation/Xcode-Cloud) | Automatically build, test, and distribute your apps with Xcode Cloud to verify changes and create high-quality apps. | `local-build` |
| [XcodeKit](https://developer.apple.com/documentation/XcodeKit) | Create extensions to add commands to the Xcode source editor. | gap: docs MCP |
| [xcselect](https://developer.apple.com/documentation/xcselect) | Access the path of the macOS SDK available on the host system. | gap: docs MCP |
| [XCTest](https://developer.apple.com/documentation/XCTest) | Create and run unit tests, performance tests, and UI tests for your Xcode project. | `swift-testing`, `modernize-tests` |
| [XCUIAutomation](https://developer.apple.com/documentation/XCUIAutomation) | Replicate sequences of interactions and make sure that your app’s user interface behaves as intended. | `swift-testing`, `device-interaction` |

## Graphics and Games

| Technology | What it does | Skills |
|---|---|---|
| [ARKit](https://developer.apple.com/documentation/ARKit) | Integrate hardware sensing features to produce augmented reality apps and games. | `realitykit` |
| [ColorSync](https://developer.apple.com/documentation/ColorSync) | Reproduce colors accurately across a range of input, output, and display devices. | gap: docs MCP |
| [Compositor Services](https://developer.apple.com/documentation/CompositorServices) | Take control of the drawing environment and render your own content using Metal. | gap: docs MCP |
| [Compute Graph](https://developer.apple.com/documentation/ComputeGraph) | Build and run custom particle effects and compute simulations for RealityKit using a programmable node graph. | gap: docs MCP |
| [Core Graphics](https://developer.apple.com/documentation/CoreGraphics) | Harness the power of Quartz technology to perform lightweight 2D rendering with high-fidelity output. Handle path-based drawing, antialiased rendering, gradients, images, color management, PDF documents, and more. | gap: docs MCP |
| [Core Image](https://developer.apple.com/documentation/CoreImage) | Use built-in or custom filters to process still and video images. | gap: docs MCP |
| [Foveated Streaming](https://developer.apple.com/documentation/FoveatedStreaming) | Foveated Streaming enables visionOS apps to display high-resolution, low-latency immersive content from streaming endpoints. | gap: docs MCP |
| [Game Controller](https://developer.apple.com/documentation/GameController) | Support hardware game controllers in your game. | gap: docs MCP |
| [GameKit](https://developer.apple.com/documentation/GameKit) | Enable players to interact with friends, compare leaderboard ranks, earn achievements, and participate in multiplayer games. | `gamekit` |
| [GameplayKit](https://developer.apple.com/documentation/GameplayKit) | Architect and organize your game logic. Incorporate common gameplay behaviors such as random number generation, artificial intelligence, pathfinding, and agent behavior. | gap: docs MCP |
| [GameSave](https://developer.apple.com/documentation/GameSave) | Store and sync your application’s save files in iCloud. | gap: docs MCP |
| [GLKit](https://developer.apple.com/documentation/GLKit) | Speed up OpenGL ES or OpenGL app development. Use math libraries, background texture loading, pre-created shader effects, and a standard view and view controller to implement your rendering loop. | gap: docs MCP |
| [Image I/O](https://developer.apple.com/documentation/ImageIO) | Read and write most image file formats, and access an image’s metadata. | gap: docs MCP |
| [Image Playground](https://developer.apple.com/documentation/ImagePlayground) | Present a system interface to generate images based on descriptive information. | gap: docs MCP |
| [Metal](https://developer.apple.com/documentation/Metal) | Render advanced 3D graphics and compute data in parallel with graphics processors. | gap: docs MCP |
| [MetalFX](https://developer.apple.com/documentation/MetalFX) | Boost your Metal app’s performance by upscaling lower-resolution content to save GPU time. | gap: docs MCP |
| [MetalKit](https://developer.apple.com/documentation/MetalKit) | Build Metal apps quicker and easier using a common set of utility classes. | gap: docs MCP |
| [Metal Performance Shaders](https://developer.apple.com/documentation/MetalPerformanceShaders) | Optimize graphics and compute performance with kernels that are fine-tuned for the unique characteristics of each Metal GPU family. | gap: docs MCP |
| [Metal Performance Shaders Graph](https://developer.apple.com/documentation/MetalPerformanceShadersGraph) | Build, compile, and execute compute graphs utilizing all the different compute devices on the platform, including GPU, CPU, and Neural Engine. | gap: docs MCP |
| [Model I/O](https://developer.apple.com/documentation/ModelIO) | Import, export, and manipulate 3D models using a common infrastructure that integrates MetalKit, GLKit, and SceneKit. | gap: docs MCP |
| [OpenGL ES](https://developer.apple.com/documentation/OpenGLES) (deprecated) | Create 3D and 2D graphics effects with this compact, efficient subset of OpenGL. | gap: docs MCP |
| [PDFKit](https://developer.apple.com/documentation/PDFKit) | Display and manipulate PDF documents in your apps. | `pdfkit` |
| [PencilKit](https://developer.apple.com/documentation/PencilKit) | Capture touch and Apple Pencil input as a drawing, and display that content from your app. | `pencilkit` |
| [Quartz](https://developer.apple.com/documentation/Quartz) | Allow users to browse, edit, and save images, using slideshows and Core Image filters. | gap: docs MCP |
| [Core Animation](https://developer.apple.com/documentation/QuartzCore) | Render, compose, and animate visual elements. | gap: docs MCP |
| [QuickTime File Format](https://developer.apple.com/documentation/quicktime-file-format) | An object-oriented file format for the storage and exchange of digital media between devices, applications, and operating systems. | gap: docs MCP |
| [RealityKit](https://developer.apple.com/documentation/RealityKit) | Simulate and render 3D content for use in your augmented reality apps. | `realitykit` |
| [ReplayKit](https://developer.apple.com/documentation/ReplayKit) | Record or stream video from the screen, and audio from the app and microphone. | gap: docs MCP |
| [RoomPlan](https://developer.apple.com/documentation/RoomPlan) | Create a 3D model of a room by interactively guiding people to scan their physical environment using a device’s camera. | gap: docs MCP |
| [SceneKit](https://developer.apple.com/documentation/SceneKit) | Create 3D games and add 3D content to apps using high-level scene descriptions, and easily add animations, physics simulation, particle effects, and realistic physically based rendering. | `scenekit` |
| [Spatial](https://developer.apple.com/documentation/Spatial) | Create and manipulate 3D mathematical primitives. | gap: docs MCP |
| [SpriteKit](https://developer.apple.com/documentation/SpriteKit) | Add high-performance 2D content with smooth animations to your app, or create a game with a high-level set of 2D game-based tools. | `spritekit` |
| [TabletopKit](https://developer.apple.com/documentation/TabletopKit) | Create multiplayer spatial games on a virtual table surface and use FaceTime to invite players. | `tabletopkit` |
| [Touch Controller](https://developer.apple.com/documentation/TouchController) | Integrate onscreen touch controls into your Metal-based games. | gap: docs MCP |
| [USD](https://developer.apple.com/documentation/USD) | An efficient and scalable way to represent 3D scenes. | `usdkit` |

## Media

| Technology | What it does | Skills |
|---|---|---|
| [Apple Ads](https://developer.apple.com/documentation/apple_ads) (deprecated) | Drive app discovery by creating and managing campaigns with the Apple Ads Campaign Management API. | gap: docs MCP |
| [Apple Music Feed](https://developer.apple.com/documentation/AppleMusicFeed) | Access the content of the Apple Music Catalog in bulk. | gap: docs MCP |
| [Apple News](https://developer.apple.com/documentation/AppleNews) | Design, create, and publish signature content for Apple News. | gap: docs MCP |
| [Assets Library](https://developer.apple.com/documentation/AssetsLibrary) | Access the assets in a user’s media library. | gap: docs MCP |
| [Audio Toolbox](https://developer.apple.com/documentation/AudioToolbox) | Record or play audio, convert formats, parse audio streams, and configure your audio session. | gap: docs MCP |
| [Audio Unit](https://developer.apple.com/documentation/AudioUnit) | Add sophisticated audio manipulation and processing capabilities to your app. | gap: docs MCP |
| [AVFAudio](https://developer.apple.com/documentation/AVFAudio) | Play, record, and process audio; configure your app’s system audio behavior. | gap: docs MCP |
| [AVFoundation](https://developer.apple.com/documentation/AVFoundation) | Work with audiovisual assets, control device cameras, process audio, and configure system audio interactions. | `photokit`, `avkit` |
| [AVKit](https://developer.apple.com/documentation/AVKit) | Adopt the system’s video playback interfaces, and integrate your camera app with capture hardware. | `avkit` |
| [AVRouting](https://developer.apple.com/documentation/AVRouting) | Display custom destinations to stream media in the system route picker. | `media-device-routing` |
| [AVSystemRouting](https://developer.apple.com/documentation/AVSystemRouting) | Send media from your app to a TV, speaker, or other device through a media device extension. | gap: docs MCP |
| [Cinematic](https://developer.apple.com/documentation/Cinematic) | Integrate playback and editing of assets captured in Cinematic mode into your app. | gap: docs MCP |
| [Core Audio](https://developer.apple.com/documentation/CoreAudio) | Use the Core Audio framework to interact with device’s audio hardware. | gap: docs MCP |
| [CoreAudioKit](https://developer.apple.com/documentation/CoreAudioKit) | Add user interfaces to audio units. | gap: docs MCP |
| [Core Audio Types](https://developer.apple.com/documentation/CoreAudioTypes) | Use specialized data types to interact with audio streams, complex buffers, and audiovisual timestamps. | gap: docs MCP |
| [Core Haptics](https://developer.apple.com/documentation/CoreHaptics) | Compose and play haptic patterns to customize your iOS app’s haptic feedback. | gap: docs MCP |
| [Core Media](https://developer.apple.com/documentation/CoreMedia) | Represent time-based audio-visual assets with essential data types. | gap: docs MCP |
| [Core Media I/O](https://developer.apple.com/documentation/CoreMediaIO) | Securely support custom camera devices in macOS. | gap: docs MCP |
| [Core MIDI](https://developer.apple.com/documentation/CoreMIDI) | Communicate with MIDI devices such as hardware keyboards and synthesizers. | gap: docs MCP |
| [Core Video](https://developer.apple.com/documentation/CoreVideo) | Process digital video, including manipulation of individual frames, using a pipeline-based API and support for both Metal and OpenGL. | gap: docs MCP |
| [DeviceDiscoveryExtension](https://developer.apple.com/documentation/DeviceDiscoveryExtension) | Stream media to a third-party device that a user selects in a system menu. | gap: docs MCP |
| [Group Activities](https://developer.apple.com/documentation/GroupActivities) | Create app-specific activities your users can share and experience together. | `shareplay-activities` |
| [HTTP Live Streaming](https://developer.apple.com/documentation/HTTP-Live-Streaming) | Send audio and video to iOS, tvOS, and macOS devices. | gap: docs MCP |
| [ImageCaptureCore](https://developer.apple.com/documentation/ImageCaptureCore) | Browse for media devices and control them programmatically from your app. | gap: docs MCP |
| [Immersive Media Support](https://developer.apple.com/documentation/ImmersiveMediaSupport) | Read and write essential Apple Immersive Video metadata. | gap: docs MCP |
| [iTunes Library](https://developer.apple.com/documentation/iTunesLibrary) | Retrieve the properties of the media in the user’s iTunes library. | gap: docs MCP |
| [LockedCameraCapture](https://developer.apple.com/documentation/LockedCameraCapture) | Capture content with your app’s camera experience when the device is locked. | gap: docs MCP |
| [Media Accessibility](https://developer.apple.com/documentation/MediaAccessibility) | Make your app’s media more accessible by supporting people’s systemwide preferences for video and audio content. | gap: docs MCP |
| [Media Device](https://developer.apple.com/documentation/MediaDevice) | Let people stream media from any iOS app to your playback hardware through the media device picker. | `media-device-routing` |
| [MediaExtension](https://developer.apple.com/documentation/MediaExtension) | This framework provides a means for developers to create format readers, video decoders, and RAW processors for media that the system doesn’t natively support. | gap: docs MCP |
| [Media Intelligence](https://developer.apple.com/documentation/MediaIntelligence) | Analyze video content and group faces in images using on-device machine learning. | `mediaintelligence` |
| [Media Library](https://developer.apple.com/documentation/MediaLibrary) | Access read-only collections of the user’s multimedia content. | gap: docs MCP |
| [Media Player](https://developer.apple.com/documentation/MediaPlayer) | Find and play songs, audio podcasts, audio books, and more from within your app. | `musickit`, `nowplaying` |
| [Media Setup](https://developer.apple.com/documentation/MediaSetup) | Enable users to configure HomePod speakers to stream music directly from your media service. | gap: docs MCP |
| [Media Toolbox](https://developer.apple.com/documentation/MediaToolbox) | Enable support for media format readers; tap and process audio from an audio mix. | gap: docs MCP |
| [MusicKit](https://developer.apple.com/documentation/MusicKit) | Integrate your app with Apple Music. | `musickit` |
| [MusicKitJS](https://developer.apple.com/documentation/) |  | gap: docs MCP |
| [Now Playing](https://developer.apple.com/documentation/NowPlaying) | Make your app’s media playback controls available on the Lock Screen, Control Center, and connected accessories. | `nowplaying` |
| [PHASE](https://developer.apple.com/documentation/PHASE) | Create dynamic audio experiences in your game or app that react to events and cues in the environment. | gap: docs MCP |
| [PhotoKit](https://developer.apple.com/documentation/PhotoKit) | Work with image and video assets that the Photos app manages, including those from iCloud Photos and Live Photos. | `photokit` |
| [Professional Video Applications](https://developer.apple.com/documentation/professional_video_applications) | Exchange data with Final Cut Pro, and create effects plug-ins for Final Cut Pro and Motion. | gap: docs MCP |
| [Quick Look Thumbnailing](https://developer.apple.com/documentation/QuickLookThumbnailing) | Generate thumbnails for common file types and add a Thumbnail Extension to your app to enable others to create thumbnails of your custom files. | gap: docs MCP |
| [ScreenCaptureKit](https://developer.apple.com/documentation/ScreenCaptureKit) | Stream screen content and audio to your app with fine-grained control over what you capture. | `screencapturekit` |
| [Screen Saver](https://developer.apple.com/documentation/ScreenSaver) | Animate screen savers, and interact with the screen saver infrastructure. | gap: docs MCP |
| [ShazamKit](https://developer.apple.com/documentation/ShazamKit) | Find information about a specific audio recording when a segment of it’s part of captured sound in the Shazam catalog or your custom catalog. | gap: docs MCP |
| [SiriKit Cloud Media](https://developer.apple.com/documentation/SiriKitCloudMedia) | Stream music directly to HomePod speakers from your media service. | gap: docs MCP |
| [Sound Analysis](https://developer.apple.com/documentation/SoundAnalysis) | Classify various sounds by analyzing audio files or streams. | gap: docs MCP |
| [Video Toolbox](https://developer.apple.com/documentation/VideoToolbox) | Work directly with hardware-accelerated video encoding and decoding capabilities. | gap: docs MCP |
| [Video Subscriber Account](https://developer.apple.com/documentation/VideoSubscriberAccount) | Support TV provider and Apple TV app functionality. | gap: docs MCP |

## System

| Technology | What it does | Skills |
|---|---|---|
| [Accelerate](https://developer.apple.com/documentation/Accelerate) | Make large-scale mathematical computations and image calculations, optimized for high performance and low energy consumption. | gap: docs MCP |
| [Accessory Access](https://developer.apple.com/documentation/AccessoryAccess) | Manage access to connected USB accessories. | gap: docs MCP |
| [AccessorySetupKit](https://developer.apple.com/documentation/AccessorySetupKit) | Enable privacy-preserving discovery and configuration of accessories. | `accessorysetupkit`, `core-bluetooth` |
| [Accessory Transport Extension](https://developer.apple.com/documentation/AccessoryTransportExtension) | Transfer data securely to connected accessories that you develop. | gap: docs MCP |
| [Account & Organizational Data Sharing](https://developer.apple.com/documentation/AccountOrganizationalDataSharing) | Provide people with the ability to authorize your apps and websites that access information about them on Apple REST services, like Roster API. | gap: docs MCP |
| [Apple silicon](https://developer.apple.com/documentation/apple-silicon) | Get the resources you need to create software for Macs with Apple silicon. | gap: docs MCP |
| [Apple Archive](https://developer.apple.com/documentation/AppleArchive) | Perform multithreaded lossless compression of directories, files, and data. | gap: docs MCP |
| [App Tracking Transparency](https://developer.apple.com/documentation/AppTrackingTransparency) | Request authorization to access app-related data that your app can use to track the person or the device. | `privacy-manifests`, `permission-priming` |
| [AudioDriverKit](https://developer.apple.com/documentation/AudioDriverKit) | Develop drivers for audio devices. | gap: docs MCP |
| [Authentication Services](https://developer.apple.com/documentation/AuthenticationServices) | Make it easy for users to log into apps and services. | `authentication` |
| [BlockStorageDeviceDriverKit](https://developer.apple.com/documentation/BlockStorageDeviceDriverKit) | Develop drivers for custom storage devices that communicate with the driver using custom protocols. | gap: docs MCP |
| [CFNetwork](https://developer.apple.com/documentation/CFNetwork) | Access network services and handle changes in network configurations. Build on abstractions of network protocols to simplify tasks such as working with BSD sockets, administering HTTP and FTP servers, and managing Bonjour services. | gap: docs MCP |
| [Collaboration](https://developer.apple.com/documentation/Collaboration) | Find and access identities, that is, users and groups. Display the Identity Picker, which lets users create and select identities. | gap: docs MCP |
| [Compression](https://developer.apple.com/documentation/Compression) | Leverage compression algorithms for lossless data compression. | gap: docs MCP |
| [Core Bluetooth](https://developer.apple.com/documentation/CoreBluetooth) | Communicate with Bluetooth low energy and BR/EDR (“Classic”) Devices. | `core-bluetooth` |
| [Core HID](https://developer.apple.com/documentation/CoreHID) | Interact with keyboards, mice, and other human interface devices. | gap: docs MCP |
| [Core NFC](https://developer.apple.com/documentation/CoreNFC) | Detect NFC tags, read messages that contain NDEF data, and save data to writable tags. | `core-nfc` |
| [Core Services](https://developer.apple.com/documentation/coreservices) | Access and manage key operating system services, such as launch and identity services. | gap: docs MCP |
| [Core Telephony](https://developer.apple.com/documentation/CoreTelephony) | Access information about a user’s cellular service provider, such as its unique identifier and whether the carrier allows VoIP. | gap: docs MCP |
| [Core WLAN](https://developer.apple.com/documentation/CoreWLAN) | Query AirPort interfaces and choose wireless networks. | gap: docs MCP |
| [Apple CryptoKit](https://developer.apple.com/documentation/CryptoKit) | Perform cryptographic operations securely and efficiently. | `cryptokit` |
| [CryptoTokenKit](https://developer.apple.com/documentation/CryptoTokenKit) | Access security tokens and the cryptographic assets they store. | `cryptotokenkit` |
| [Darwin Notify](https://developer.apple.com/documentation/DarwinNotify) | Send and receive Darwin notifications. | gap: docs MCP |
| [DeviceDiscoveryUI](https://developer.apple.com/documentation/DeviceDiscoveryUI) | Display an interface that lets people connect iOS, iPadOS, tvOS, watchOS, and Mac Catalyst apps over peer-to-peer networks. | gap: docs MCP |
| [Device Management](https://developer.apple.com/documentation/DeviceManagement) | Manage your organization’s devices remotely. | gap: docs MCP |
| [Disk Arbitration](https://developer.apple.com/documentation/DiskArbitration) | Provides mechanisms to register and block disk mount or unmount events. | gap: docs MCP |
| [DiskImageKit](https://developer.apple.com/documentation/DiskImageKit) | Create, open, and manage disk images. | gap: docs MCP |
| [Dispatch](https://developer.apple.com/documentation/Dispatch) | Execute code concurrently on multicore hardware by submitting work to dispatch queues managed by the system. | gap: docs MCP |
| [dnssd](https://developer.apple.com/documentation/dnssd) | Discover, publish, and resolve network services on a local area or wide area network. | gap: docs MCP |
| [DriverKit](https://developer.apple.com/documentation/DriverKit) | Develop device drivers that run in user space. | gap: docs MCP |
| [Endpoint Security](https://developer.apple.com/documentation/EndpointSecurity) | Develop system extensions that enhance user security. | gap: docs MCP |
| [Exception Handling](https://developer.apple.com/documentation/ExceptionHandling) | Monitor and debug exceptional conditions in code. | gap: docs MCP |
| [Execution Policy](https://developer.apple.com/documentation/ExecutionPolicy) | Provide functionality so developer tools can manage execution policy exceptions. | gap: docs MCP |
| [Exposure Notification](https://developer.apple.com/documentation/ExposureNotification) | Implement a COVID-19 exposure notification system that protects user privacy. | gap: docs MCP |
| [External Accessory](https://developer.apple.com/documentation/ExternalAccessory) | Communicate with accessories that connect to a device with the Apple Lightning connector, or with Bluetooth wireless technology. | gap: docs MCP |
| [Finder Sync](https://developer.apple.com/documentation/FinderSync) | Modify the Finder’s user interface to express file synchronization and control. | gap: docs MCP |
| [Force Feedback](https://developer.apple.com/documentation/ForceFeedback) | Control force feedback devices attached to the system. Develop plug-ins that enable communication with force feedback hardware. | gap: docs MCP |
| [FSKit](https://developer.apple.com/documentation/FSKit) | Implement a file system that runs in user space. | gap: docs MCP |
| [GSS](https://developer.apple.com/documentation/GSS) | Conduct secure, authenticated network transactions. | gap: docs MCP |
| [HIDDriverKit](https://developer.apple.com/documentation/HIDDriverKit) | Develop drivers for human-interface devices, such as keyboards, pointing devices, and digitizers like pens and touch pads. | gap: docs MCP |
| [Hypervisor](https://developer.apple.com/documentation/Hypervisor) | Build virtualization solutions on top of a lightweight hypervisor, without third-party kernel extensions. | gap: docs MCP |
| [InputMethodKit](https://developer.apple.com/documentation/InputMethodKit) | Develop input methods and manage communication with client applications, candidates windows, and input method modes. | gap: docs MCP |
| [IOBluetooth](https://developer.apple.com/documentation/IOBluetooth) | Gain user-space access to Bluetooth devices. | gap: docs MCP |
| [IOBluetooth UI](https://developer.apple.com/documentation/IOBluetoothUI) | Present an interface through which users can pair their devices with other Bluetooth devices. | gap: docs MCP |
| [IOKit](https://developer.apple.com/documentation/iokit) | Access hardware devices and drivers from your apps and services. | gap: docs MCP |
| [IOSurface](https://developer.apple.com/documentation/IOSurface) | Share hardware-accelerated buffer data (framebuffers and textures) across multiple processes. Manage image memory more efficiently. | gap: docs MCP |
| [IOUSBHost](https://developer.apple.com/documentation/IOUSBHost) | Create host-mode user space drivers for USB devices. | gap: docs MCP |
| [Kernel](https://developer.apple.com/documentation/kernel) | Develop kernel-resident device drivers and kernel extensions. | gap: docs MCP |
| [Latent Semantic Mapping](https://developer.apple.com/documentation/LatentSemanticMapping) | Classify text and other token-based content into developer-defined categories. | gap: docs MCP |
| [LightweightCodeRequirements](https://developer.apple.com/documentation/LightweightCodeRequirements) | Test the identity of executable code on disk and in running processes. | gap: docs MCP |
| [Local Authentication](https://developer.apple.com/documentation/LocalAuthentication) | Authenticate users biometrically or with a passphrase they already know. | `authentication` |
| [Local Authentication Embedded UI](https://developer.apple.com/documentation/LocalAuthenticationEmbeddedUI) | Present a standard local authentication view icon in a custom authentication view. | gap: docs MCP |
| [MetricKit](https://developer.apple.com/documentation/MetricKit) | Measure your app’s performance using daily metric and diagnostic reports from real users. | `metrickit` |
| [MIDIDriverKit](https://developer.apple.com/documentation/MIDIDriverKit) | Develop drivers for MIDI devices. | gap: docs MCP |
| [ML Compute](https://developer.apple.com/documentation/MLCompute) | Accelerate training and validation of neural networks across the CPU and one or more GPUs. | gap: docs MCP |
| [Nearby Interaction](https://developer.apple.com/documentation/NearbyInteraction) | Locate and interact with nearby devices using identifiers, distance, and direction. | gap: docs MCP |
| [Network](https://developer.apple.com/documentation/Network) | Create network connections to send and receive data using transport and security protocols. | `ios-networking` |
| [Network Extension](https://developer.apple.com/documentation/NetworkExtension) | Customize and extend core networking features. | gap: docs MCP |
| [NetworkingDriverKit](https://developer.apple.com/documentation/NetworkingDriverKit) | Develop drivers for Ethernet networking devices. | gap: docs MCP |
| [Open Directory](https://developer.apple.com/documentation/OpenDirectory) | Authenticate users, and search for contact information in Open Directory and LDAP directories. | gap: docs MCP |
| [os](https://developer.apple.com/documentation/os) | Coordinate the scheduling and synchronization of your app’s tasks, and log information to the console to diagnose issues. | gap: docs MCP |
| [OSLog](https://developer.apple.com/documentation/OSLog) | A unified logging system for the reading of historical data. | gap: docs MCP |
| [Paravirtualized Graphics](https://developer.apple.com/documentation/ParavirtualizedGraphics) | Add graphics acceleration to your guest driver stack. | gap: docs MCP |
| [PCIDriverKit](https://developer.apple.com/documentation/PCIDriverKit) | Develop device drivers for Peripheral Component Interconnect (PCI) accessories. | gap: docs MCP |
| [SCSIPeripheralsDriverKit](https://developer.apple.com/documentation/SCSIPeripheralsDriverKit) | Develop drivers for peripherals that use SCSI Block Command and Multimedia Command protocols. | gap: docs MCP |
| [SCSIControllerDriverKit](https://developer.apple.com/documentation/SCSIControllerDriverKit) | Develop drivers for SCSI protocol-based devices. | gap: docs MCP |
| [Security](https://developer.apple.com/documentation/Security) | Secure the data your app manages, and control access to your app. | `swift-security` |
| [Security Foundation](https://developer.apple.com/documentation/SecurityFoundation) | Restrict a user’s access to particular features in your Mac app or daemon. | gap: docs MCP |
| [Security Interface](https://developer.apple.com/documentation/SecurityInterface) | Provide user interface elements for security features such as authorization, access to digital certificates, and access to items in keychains. | gap: docs MCP |
| [SensorKit](https://developer.apple.com/documentation/SensorKit) | Retrieve data and derived metrics from sensors on an iPhone, or paired Apple Watch. | `sensorkit` |
| [SerialDriverKit](https://developer.apple.com/documentation/SerialDriverKit) | Develop drivers for serial I/O devices connected to your Mac. | gap: docs MCP |
| [Service Management](https://developer.apple.com/documentation/ServiceManagement) | Manage startup items, launch agents, and launch daemons from within an app. | gap: docs MCP |
| [simd](https://developer.apple.com/documentation/simd-library) | Perform computations on small vectors and matrices. | gap: docs MCP |
| [System](https://developer.apple.com/documentation/System) | Perform low-level file operations using type-safe APIs. | gap: docs MCP |
| [System Configuration](https://developer.apple.com/documentation/SystemConfiguration) | Allow applications to access a device’s network configuration settings. Determine the reachability of the device, such as whether Wi-Fi or cell connectivity are active. | gap: docs MCP |
| [System Extensions](https://developer.apple.com/documentation/SystemExtensions) | Install and manage user space code that extends the capabilities of macOS. | gap: docs MCP |
| [Thread Network](https://developer.apple.com/documentation/ThreadNetwork) | Create robust, smart device networks using Thread Border Routers. | gap: docs MCP |
| [Uniform Type Identifiers](https://developer.apple.com/documentation/UniformTypeIdentifiers) | Provide uniform type identifiers that describe file types for storage or transfer. | gap: docs MCP |
| [USBDriverKit](https://developer.apple.com/documentation/USBDriverKit) | Develop drivers for USB-based devices. | gap: docs MCP |
| [USBSerialDriverKit](https://developer.apple.com/documentation/USBSerialDriverKit) | Develop drivers for serial USB devices connected to your Mac. | gap: docs MCP |
| [VideoDriverKit](https://developer.apple.com/documentation/VideoDriverKit) | Develop drivers for video capture and playback devices. | gap: docs MCP |
| [Virtualization](https://developer.apple.com/documentation/Virtualization) | Create virtual machines and run macOS and Linux-based operating systems. | gap: docs MCP |
| [vmnet](https://developer.apple.com/documentation/vmnet) | Connect with network interfaces to read and write packets on guest operating systems. | gap: docs MCP |
| [Wi-Fi Infrastructure](https://developer.apple.com/documentation/WiFiInfrastructure) | Share Wi-Fi network credentials securely between devices and connected accessories. | gap: docs MCP |
| [XPC](https://developer.apple.com/documentation/XPC) | Access a low-level interprocess communication mechanism. | gap: docs MCP |

## Web

| Technology | What it does | Skills |
|---|---|---|
| [Apple Ads Platform API](https://developer.apple.com/documentation/Apple-Ads-Platform-API) | Programmatically manage App Store and Apple Maps advertising campaigns through a single RESTful API. | gap: docs MCP |
| [Apple Music API](https://developer.apple.com/documentation/AppleMusicAPI) | Integrate streaming music with catalog and personal content. | gap: docs MCP |
| [Apple Pay on the Web](https://developer.apple.com/documentation/ApplePayontheWeb) | Support Apple Pay on your website with JavaScript-based APIs. | gap: docs MCP |
| [Apple Pay Web Merchant Registration API](https://developer.apple.com/documentation/ApplePayWebMerchantRegistrationAPI) | Manage merchant registration through your web platform. | gap: docs MCP |
| [Apple Pay Merchant Token Usage Information API](https://developer.apple.com/documentation/ApplePayMerchantTokenUsageInformation) | Add details about your merchant token usage information package. | gap: docs MCP |
| [Apple TV Feed](https://developer.apple.com/documentation/AppleTVFeed) | Access the content of the Apple TV Catalog in bulk. | gap: docs MCP |
| [App Store Connect API](https://developer.apple.com/documentation/AppStoreConnectAPI) | The data structure that represents an app store connect api resource. | `asc (CLI)` |
| [BrowserEngineCore](https://developer.apple.com/documentation/BrowserEngineCore) | Integrate an alternative browser engine into your web browser app. | gap: docs MCP |
| [BrowserEngineKit](https://developer.apple.com/documentation/BrowserEngineKit) | Create a browser that renders content using an alternative browser engine. | `browserenginekit` |
| [CloudKit JS](https://developer.apple.com/documentation/CloudKitJS) | Provide access from your web app to your CloudKit app’s containers and databases. | gap: docs MCP |
| [CKTool JS](https://developer.apple.com/documentation/CKToolJS) | Manage your CloudKit containers and databases from JavaScript. | gap: docs MCP |
| [Link Presentation](https://developer.apple.com/documentation/LinkPresentation) | Fetch, provide, and present rich links in your app. | gap: docs MCP |
| [LivePhotosKit JS](https://developer.apple.com/documentation/LivePhotosKitJS) | Play Live Photos on the web. | gap: docs MCP |
| [MapKit JS](https://developer.apple.com/documentation/MapKitJS) | Embed interactive Apple Maps on your website, annotate points of interest, and perform georelated searches. | gap: docs MCP |
| [Apple Pay Merchant Token Management API](https://developer.apple.com/documentation/MerchantTokenNotificationServices) | Retrieve and manage payment life-cycle events for your Apple Pay merchant tokens. | gap: docs MCP |
| [Notary API](https://developer.apple.com/documentation/NotaryAPI) | Submit your macOS software for notarization through a web interface. | gap: docs MCP |
| [Safari app extensions](https://developer.apple.com/documentation/safari-app-extensions) | Learn how Safari app extensions extend the web-browsing experience in Safari by leveraging web technologies and native code. | gap: docs MCP |
| [Screen Time](https://developer.apple.com/documentation/ScreenTime) | Share and manage web-usage data, and observe changes made by a parent or guardian. | gap: docs MCP |
| [Sign in with Apple](https://developer.apple.com/documentation/SigninwithApple) | Provide users the ability to sign in to your apps and websites using their Apple Account. | gap: docs MCP |
| [Siri Event Suggestions Markup](https://developer.apple.com/documentation/SiriEventSuggestionsMarkup) | Update users’ calendars and inform suggestions from Siri with reservation data embedded in email and webpages. | gap: docs MCP |
| [Maps Web Snapshots](https://developer.apple.com/documentation/Snapshots) | Create a static image of a map from a URL. | gap: docs MCP |
| [Updates](https://developer.apple.com/documentation/Updates) | Latest additions to documentation and platform release notes. | gap: docs MCP |
| [WebKit JS](https://developer.apple.com/documentation/webkitjs) | Access and modify DOM elements within a webpage, including touch events and visual effects. | gap: docs MCP |

## Design

| Technology | What it does | Skills |
|---|---|---|
| [Human Interface Guidelines](https://developer.apple.com/documentation/human-interface-guidelines) | The HIG contains guidance and best practices that can help you design a great experience for any Apple platform. | gap: docs MCP |
