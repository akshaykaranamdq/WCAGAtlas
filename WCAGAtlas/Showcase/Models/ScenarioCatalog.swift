//
//  ScenarioCatalog.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//


import SwiftUI

enum Severity: String, CaseIterable {
    case critical = "Critical"
    case serious = "Serious"
    case moderate = "Moderate"

    var color: Color {
        switch self {
        case .critical: return .red
        case .serious: return .orange
        case .moderate: return .blue
        }
    }
}

// MARK: - Severity presentation (never colour-only: icon + text)

extension Severity {
    var symbol: String {
        switch self {
        case .critical: return "exclamationmark.octagon.fill"
        case .serious:  return "exclamationmark.triangle.fill"
        case .moderate: return "info.circle.fill"
        }
    }
}

enum ScenarioCategory: String, CaseIterable {
    case nameAndLabels = "1. Name & Labels (01–05)"
    case rolesAndLinks = "2. Roles, Links & Static Text (06–13)"
    case statesAndValues = "3. States & Values (14–18)"
    case customVsNative = "4. Custom vs. Native Controls (19–35)"
}

struct DemoScenario: Identifiable {
    let id: Int
    let category: ScenarioCategory
    let appTitle: String
    let checkpoint: String
    let severity: Severity
    let badVoiceOver: String
    let goodVoiceOver: String
    let codeFix: String
}

enum ScenarioCatalog {
    static let all: [DemoScenario] = [
        // MARK: - 1. Name & Labels (1-5)
        DemoScenario(
            id: 1,
            category: .nameAndLabels,
            appTitle: "Smart Home: Living Room Brightness Slider",
            checkpoint: "The control is missing an accessible name/label.",
            severity: .critical,
            badVoiceOver: "\"50%, Adjustable\" — User has no idea what setting is at 50%.",
            goodVoiceOver: "\"Living Room Brightness, 50%, Adjustable\"",
            codeFix: "Slider(value: $brightness, in: 0...100) { Text(\"Living Room Brightness\") }"
        ),
        DemoScenario(
            id: 2,
            category: .nameAndLabels,
            appTitle: "Voice Memos: Red Record Circle",
            checkpoint: "The control is missing both a role and an accessible name/label.",
            severity: .critical,
            badVoiceOver: "(Skipped or unlabelled shape) — Missing both Name and Button role.",
            goodVoiceOver: "\"Start Recording, Button\"",
            codeFix: "Use native Button { ... } label: { ... } + .accessibilityLabel(\"Start Recording\")"
        ),
        DemoScenario(
            id: 3,
            category: .nameAndLabels,
            appTitle: "Banking App: Account Number Field",
            checkpoint: "Form control is not programmatically associated with its visible label.",
            severity: .critical,
            badVoiceOver: "\"Text field\" — Label hidden with .accessibilityHidden(true).",
            goodVoiceOver: "\"Account Number, Text field\"",
            codeFix: "Keep visible Text(\"Account Number\") accessible + .accessibilityLabel(\"Account Number\")"
        ),
        DemoScenario(
            id: 4,
            category: .nameAndLabels,
            appTitle: "Music Player: Heart Favorite Button",
            checkpoint: "The button is missing an accessible name/label. Purpose is not conveyed.",
            severity: .critical,
            badVoiceOver: "\"Button\" — Empty accessibility label hides the heart icon's purpose.",
            goodVoiceOver: "\"Add to Liked Songs, Button\"",
            codeFix: ".accessibilityLabel(isLiked ? \"Remove from Liked Songs\" : \"Add to Liked Songs\")"
        ),
        DemoScenario(
            id: 5,
            category: .nameAndLabels,
            appTitle: "Photo Editor: Crop Image Tool",
            checkpoint: "The button is missing both a role and an accessible name/label.",
            severity: .critical,
            badVoiceOver: "\"Crop\" (static image) — Reads raw SF Symbol name without Button role.",
            goodVoiceOver: "\"Crop Photo, Button\"",
            codeFix: "Wrap Image in Button { ... } and add .accessibilityLabel(\"Crop Photo\")"
        ),

        // MARK: - 2. Roles, Links & Static Text (6-13)
        DemoScenario(
            id: 6,
            category: .rolesAndLinks,
            appTitle: "Settings: Privacy & Security Row",
            checkpoint: "The control is missing a role.",
            severity: .critical,
            badVoiceOver: "\"Privacy & Security\" — Built with HStack + .onTapGesture; lacks Button role.",
            goodVoiceOver: "\"Privacy & Security, Button\"",
            codeFix: "Use Button or add .accessibilityElement(children: .combine).accessibilityAddTraits(.isButton)"
        ),
        DemoScenario(
            id: 7,
            category: .rolesAndLinks,
            appTitle: "News Reader: Article Headline",
            checkpoint: "The control has an incorrect role.",
            severity: .serious,
            badVoiceOver: "\"Breaking News: Tech Summit, Button\" — Non-tappable headline given .isButton.",
            goodVoiceOver: "\"Breaking News: Tech Summit, Heading\"",
            codeFix: "Use .accessibilityAddTraits(.isHeader) instead of .isButton"
        ),
        DemoScenario(
            id: 8,
            category: .rolesAndLinks,
            appTitle: "Food Delivery: Place Order CTA",
            checkpoint: "The button does not have a role.",
            severity: .serious,
            badVoiceOver: "\"Place Order — $24.50\" — Styled Text + .onTapGesture reads as plain text.",
            goodVoiceOver: "\"Place Order — $24.50, Button\"",
            codeFix: "Use native Button(\"Place Order — $24.50\") { ... } or .accessibilityAddTraits(.isButton)"
        ),
        DemoScenario(
            id: 9,
            category: .rolesAndLinks,
            appTitle: "Courier App: Static Tracking ID",
            checkpoint: "Informative text (static text) is implemented with an interactive role.",
            severity: .moderate,
            badVoiceOver: "\"Tracking ID: TRK-90482, Button\" — Static text falsely announces as a button.",
            goodVoiceOver: "\"Tracking ID: TRK-90482\"",
            codeFix: "Remove .accessibilityAddTraits(.isButton) from non-interactive Text"
        ),
        DemoScenario(
            id: 10,
            category: .rolesAndLinks,
            appTitle: "About Screen: App Version Number",
            checkpoint: "Informative text (static text) is implemented with a state.",
            severity: .moderate,
            badVoiceOver: "\"App Version 4.2.0, Selected\" — Static footer text has .isSelected trait.",
            goodVoiceOver: "\"App Version 4.2.0\"",
            codeFix: "Remove .accessibilityAddTraits(.isSelected) from static Text"
        ),
        DemoScenario(
            id: 11,
            category: .rolesAndLinks,
            appTitle: "Mail Inbox: Message Preview Row",
            checkpoint: "Actionable item lacks a role or semantic markup to indicate it is actionable.",
            severity: .serious,
            badVoiceOver: "\"Alex Morgan, Flight Itinerary...\" — Row uses .onTapGesture with no Button trait.",
            goodVoiceOver: "\"Alex Morgan, Flight Itinerary..., Button\"",
            codeFix: "Use NavigationLink or Button for actionable list rows"
        ),
        DemoScenario(
            id: 12,
            category: .rolesAndLinks,
            appTitle: "Sign Up: External Privacy Policy Link",
            checkpoint: "A control opens Safari but is missing the link trait.",
            severity: .serious,
            badVoiceOver: "\"Read Privacy Policy, Button\" — Uses Button instead of Link for web URL.",
            goodVoiceOver: "\"Read Privacy Policy, Link\"",
            codeFix: "Use native Link(\"Read Privacy Policy\", destination: url)"
        ),
        DemoScenario(
            id: 13,
            category: .rolesAndLinks,
            appTitle: "Calendar: Event Details Popover",
            checkpoint: "A control that looks like a popover doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "VoiceOver swipes past floating ZStack card into background screen elements.",
            goodVoiceOver: "Focus stays contained inside native .popover until dismissed.",
            codeFix: ".popover(isPresented: $showInfo) { EventInfoView() }"
        ),

        // MARK: - 3. States & Values (14-18)
        DemoScenario(
            id: 14,
            category: .statesAndValues,
            appTitle: "E-Commerce: Save to Wishlist Bookmark",
            checkpoint: "The control is missing a necessary state.",
            severity: .serious,
            badVoiceOver: "\"Save to Wishlist, Button\" — Icon fills visually, but state isn't announced.",
            goodVoiceOver: "\"Save to Wishlist, Saved, Button\"",
            codeFix: ".accessibilityValue(isSaved ? \"Saved\" : \"Not saved\")"
        ),
        DemoScenario(
            id: 15,
            category: .statesAndValues,
            appTitle: "Smart Lock: Front Door Status",
            checkpoint: "The control has an incorrect state.",
            severity: .serious,
            badVoiceOver: "\"Front Door, Locked, Button\" — Hardcoded \"Locked\" even when unlocked!",
            goodVoiceOver: "\"Front Door, Locked / Unlocked, Button\" — Updates dynamically when tapped.",
            codeFix: ".accessibilityValue(isLocked ? \"Locked\" : \"Unlocked\")"
        ),
        DemoScenario(
            id: 16,
            category: .statesAndValues,
            appTitle: "Checkout: Disabled Pay Button",
            checkpoint: "The disabled state of a control is not conveyed to screen reader users.",
            severity: .serious,
            badVoiceOver: "\"Pay $49.00, Button\" — Faded with .opacity(0.35), still active in VoiceOver.",
            goodVoiceOver: "\"Pay $49.00, Dimmed, Button\"",
            codeFix: "Use .disabled(true) instead of .opacity(0.35)"
        ),
        DemoScenario(
            id: 17,
            category: .statesAndValues,
            appTitle: "Flight Search: Non-Stop Filter Pill",
            checkpoint: "The selected state of a button is not conveyed to screen reader users.",
            severity: .serious,
            badVoiceOver: "\"Non-stop Only, Button\" — Highlighted blue visually, missing .isSelected.",
            goodVoiceOver: "\"Non-stop Only, Selected, Button\"",
            codeFix: ".accessibilityAddTraits(isNonStop ? .isSelected : [])"
        ),
        DemoScenario(
            id: 18,
            category: .statesAndValues,
            appTitle: "Product Page: Shipping FAQ Accordion",
            checkpoint: "The expand/collapse state of a toggle-type element is missing or incorrect.",
            severity: .serious,
            badVoiceOver: "\"Shipping & Returns, Button\" — Never communicates Expanded or Collapsed.",
            goodVoiceOver: "\"Shipping & Returns, Expanded, Button\"",
            codeFix: ".accessibilityValue(isExpanded ? \"Expanded\" : \"Collapsed\")"
        ),

        // MARK: - 4. Custom vs. Native Controls (19-35)
        DemoScenario(
            id: 19,
            category: .customVsNative,
            appTitle: "Account Settings: Delete Confirmation Alert",
            checkpoint: "A control that looks like an alert dialog or action sheet doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Custom ZStack card does not trap VoiceOver focus or announce Alert.",
            goodVoiceOver: "\"Alert, Delete Account?...\" — Native .alert traps focus properly.",
            codeFix: ".alert(\"Delete Account?\", isPresented: $showAlert) { ... }"
        ),
        DemoScenario(
            id: 20,
            category: .customVsNative,
            appTitle: "Support Form: Multi-Line Feedback Box",
            checkpoint: "A control looks like a multi-line text input (TextEditor) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Bordered box with static Text reads as plain text, not an editable field.",
            goodVoiceOver: "\"Describe your issue, Text field, Is editing\"",
            codeFix: "Use native TextEditor(text: $feedback)"
        ),
        DemoScenario(
            id: 21,
            category: .customVsNative,
            appTitle: "Promo Checkout: Single-Line Coupon Input",
            checkpoint: "A control looks like a text input (TextField) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Custom rounded HStack lacks Text Field traits and keyboard editing.",
            goodVoiceOver: "\"Promo Code, Text field\"",
            codeFix: "Use native TextField(\"Enter code\", text: $code)"
        ),
        DemoScenario(
            id: 22,
            category: .customVsNative,
            appTitle: "App Onboarding: Carousel Page Dots",
            checkpoint: "A control looks like a page indicator (UIPageControl) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Row of 4 Circle() views reads as nothing or unlabelled images.",
            goodVoiceOver: "\"Page 1 of 4, Adjustable\" — Swipe up/down changes page.",
            codeFix: "Use TabView.tabViewStyle(.page) or .accessibilityAdjustableAction"
        ),
        DemoScenario(
            id: 23,
            category: .customVsNative,
            appTitle: "Currency Converter: Currency Wheel Picker",
            checkpoint: "A control looks like a picker (UIPickerView) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Custom VStack of currency codes lacks Picker value/adjustable semantics.",
            goodVoiceOver: "\"Currency, USD, Picker item, Adjustable\"",
            codeFix: "Use native Picker(\"Currency\", selection: $currency) { ... }"
        ),
        DemoScenario(
            id: 24,
            category: .customVsNative,
            appTitle: "Hotel Booking: Check-In Date Selector",
            checkpoint: "A control looks like a date picker (UIDatePicker) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Tappable date pill reads static text without Date Picker semantics.",
            goodVoiceOver: "\"Check-In Date, Date Picker, Nov 25, 2026\"",
            codeFix: "Use native DatePicker(\"Check-In Date\", selection: $date)"
        ),
        DemoScenario(
            id: 25,
            category: .customVsNative,
            appTitle: "Cloud Drive: File Upload Progress Bar",
            checkpoint: "A control looks like a progress bar (UIProgressView) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Two overlapping Capsule() shapes convey zero progress percentage.",
            goodVoiceOver: "\"Uploading Presentation.pdf, 65%\"",
            codeFix: "Use native ProgressView(\"Uploading\", value: 0.65)"
        ),
        DemoScenario(
            id: 26,
            category: .customVsNative,
            appTitle: "Restaurant Finder: Cuisine Search Bar",
            checkpoint: "A control looks like a search bar (UISearchBar) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Rounded HStack with magnifying glass lacks Search Field traits.",
            goodVoiceOver: "\"Search restaurants, Search text field\"",
            codeFix: "Use native .searchable(text: $query) or .accessibilityAddTraits(.isSearchField)"
        ),
        DemoScenario(
            id: 27,
            category: .customVsNative,
            appTitle: "Ride Share: Economy vs. Premium Selector",
            checkpoint: "A control looks like a Segmented Control but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Custom HStack pill bar lacks Button roles and Selected state.",
            goodVoiceOver: "\"Economy, Selected, Button, 1 of 2\"",
            codeFix: "Use Picker(...).pickerStyle(.segmented)"
        ),
        DemoScenario(
            id: 28,
            category: .customVsNative,
            appTitle: "Podcast Player: Audio Scrubber Bar",
            checkpoint: "A control looks like a slider (UISlider) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Custom GeometryReader track + DragGesture cannot be swiped in VoiceOver.",
            goodVoiceOver: "\"Playback Position, 35%, Adjustable\"",
            codeFix: "Use native Slider or add .accessibilityAdjustableAction"
        ),
        DemoScenario(
            id: 29,
            category: .customVsNative,
            appTitle: "Cinema Booking: Ticket Quantity Stepper",
            checkpoint: "A control looks like a stepper (UIStepper) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Separate '-' and '+' Text views lack Stepper semantics and updated count.",
            goodVoiceOver: "\"Tickets: 2, Stepper\"",
            codeFix: "Use native Stepper(\"Tickets: \\(count)\", value: $count, in: 1...10)"
        ),
        DemoScenario(
            id: 30,
            category: .customVsNative,
            appTitle: "Notification Settings: Push Alerts Switch",
            checkpoint: "A control looks like a toggle switch (UISwitch) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "\"Push Alerts\" — Custom Capsule + Circle lacks Switch role and On/Off value.",
            goodVoiceOver: "\"Push Alerts, Switch button, On\"",
            codeFix: "Use native Toggle(\"Push Alerts\", isOn: $isPushOn)"
        ),
        DemoScenario(
            id: 31,
            category: .customVsNative,
            appTitle: "Social App: Bottom Navigation Tab Bar",
            checkpoint: "A control looks like a tab bar (UITabBar) but doesn't behave like one.",
            severity: .serious,
            badVoiceOver: "Bottom HStack of icons lacks Tab Bar container trait and Selected state.",
            goodVoiceOver: "\"Home, Selected, Tab, 1 of 3\"",
            codeFix: "Use native TabView { ... } or .accessibilityAddTraits(.isTabBar)"
        ),
        DemoScenario(
            id: 32,
            category: .customVsNative,
            appTitle: "Driver Review: 5-Star Custom Rating Control",
            checkpoint: "A custom control is not accessible.",
            severity: .serious,
            badVoiceOver: "5 separate unlabelled star images with no combined value or swipe adjustment.",
            goodVoiceOver: "\"Driver Rating, 4 out of 5 stars, Adjustable\"",
            codeFix: ".accessibilityElement(children: .ignore) + .accessibilityAdjustableAction"
        ),
        DemoScenario(
            id: 33,
            category: .customVsNative,
            appTitle: "Signup Flow: Custom Terms Checkbox",
            checkpoint: "The custom checkbox control is not accessible.",
            severity: .serious,
            badVoiceOver: "\"I agree to Terms\" — Custom square icon never announces Checked/Unchecked.",
            goodVoiceOver: "\"I agree to Terms, Checked, Button\"",
            codeFix: ".accessibilityElement(children: .combine).accessibilityAddTraits(.isButton).accessibilityValue(...)"
        ),
        DemoScenario(
            id: 34,
            category: .customVsNative,
            appTitle: "Checkout: Custom Delivery Speed Radio Group",
            checkpoint: "The custom radio button control is not accessible.",
            severity: .serious,
            badVoiceOver: "\"Same-Day Delivery\" — Custom circle icon never announces Selected state.",
            goodVoiceOver: "\"Same-Day Delivery, Selected, Button\"",
            codeFix: ".accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)"
        ),
        DemoScenario(
            id: 35,
            category: .customVsNative,
            appTitle: "Apparel Store: Custom T-Shirt Size Dropdown",
            checkpoint: "The custom select element is missing required roles and/or states or properties.",
            severity: .critical,
            badVoiceOver: "\"Size: Medium\" — Custom HStack box lacks Button role and current value semantics.",
            goodVoiceOver: "\"T-Shirt Size, Medium, Button\"",
            codeFix: "Use native Menu / Picker or add .accessibilityLabel, .accessibilityValue, and .isButton"
        )
    ]
}

// MARK: - Checkpoint model

struct Checkpoint: Identifiable {
    let id: String          // e.g. "4.1.2"
    let title: String
    let principle: String
    let level: String
    let symbol: String
    let colors: [Color]
    let scenarioCount: Int?  // nil = coming soon

    var isAvailable: Bool { scenarioCount != nil }

    static let all: [Checkpoint] = [
        Checkpoint(id: "4.1.2", title: "Name, Role, Value", principle: "Robust", level: "A",
                   symbol: "person.wave.2.fill", colors: [.blue, .purple, .pink],
                   scenarioCount: ScenarioCatalog.all.count),
        Checkpoint(id: "1.1.1", title: "Non-text Content", principle: "Perceivable", level: "A",
                   symbol: "photo.fill", colors: [.orange, .pink, .purple], scenarioCount: nil),
        Checkpoint(id: "1.3.1", title: "Info & Relationships", principle: "Perceivable", level: "A",
                   symbol: "list.bullet.indent", colors: [.teal, .blue, .indigo], scenarioCount: nil),
        Checkpoint(id: "1.4.3", title: "Contrast (Minimum)", principle: "Perceivable", level: "AA",
                   symbol: "circle.lefthalf.filled", colors: [.purple, .indigo, .cyan], scenarioCount: nil),
        Checkpoint(id: "2.4.6", title: "Headings & Labels", principle: "Operable", level: "AA",
                   symbol: "textformat.size", colors: [.pink, .orange, .yellow], scenarioCount: nil),
        Checkpoint(id: "2.5.8", title: "Target Size (Minimum)", principle: "Operable", level: "AA",
                   symbol: "hand.tap.fill", colors: [.cyan, .mint, .blue], scenarioCount: nil)
    ]
}
