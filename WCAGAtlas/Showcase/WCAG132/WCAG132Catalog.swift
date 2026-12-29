//
//  WCAG132Catalog.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 10/12/26.
//


import SwiftUI

enum WCAG132Module {
    enum Category: String, CaseIterable {
        case readingOrderAndVisibility = "1. Reading Order & Content Visibility (01–05)"
        case focusAndModalManagement = "2. Focus Order & Modal Management (06–12)"
    }

    static let definition = CheckpointModule(
        id: .wcag132,
        title: "Meaningful Sequence",
        principle: "Perceivable",
        level: "A",
        symbol: "arrow.up.arrow.down.square.fill",
        colors: [.indigo, .blue, .cyan],
        summary: "When the order in which content is read affects its meaning, a logical reading and focus sequence must be programmatically determinable by assistive technologies.",
        scenarios: scenarios,
        stageBuilder: { scenarioID, isGoodMode, speech in
            AnyView(Scenario132Batch01(scenarioID: scenarioID, isGoodMode: isGoodMode, speech: speech))
        }
    )

    static let scenarios: [WCAGScenarioItem] = [
        // MARK: - 1. Reading Order & Content Visibility (01–05)
        WCAGScenarioItem(
            id: 1, checkpointID: .wcag132, category: Category.readingOrderAndVisibility.rawValue,
            appTitle: "Airline Boarding Pass: Departure & Arrival Order",
            checkpoint: "Reading order of static content changes meaning.",
            severity: .critical,
            badVoiceOver: "\"Departure, Arrival, HYD, BLR\" — Reads all labels first, breaking route meaning.",
            goodVoiceOver: "\"Departure: HYD\" → \"Arrival: BLR\" — Logical pairs read in sequence.",
            codeFix: "Group each column with VStack { ... }.accessibilityElement(children: .combine)"
        ),
        WCAGScenarioItem(
            id: 2, checkpointID: .wcag132, category: Category.readingOrderAndVisibility.rawValue,
            appTitle: "Checkout Summary: Hidden Discount Savings (Fix A)",
            checkpoint: "Informative (static) content is not readable by a screen reader.",
            severity: .critical,
            badVoiceOver: "(Skipped) — .accessibilityHidden(true) hides \"You saved ₹500!\" from VoiceOver.",
            goodVoiceOver: "\"You saved ₹500 on this order!\" — Static savings text is exposed.",
            codeFix: "Remove .accessibilityHidden(true) from informative static Text"
        ),
        WCAGScenarioItem(
            id: 3, checkpointID: .wcag132, category: Category.readingOrderAndVisibility.rawValue,
            appTitle: "Flight Status Card: Parent Container Ignoring Text (Fix B)",
            checkpoint: "Informative (static) content is not readable by a screen reader.",
            severity: .critical,
            badVoiceOver: "\"Flight AI-504\" — Parent uses .accessibilityElement(children: .ignore), dropping Gate & Delay status.",
            goodVoiceOver: "\"Flight AI-504, Gate B12 • Delayed 20 mins\" — Child text combined properly.",
            codeFix: "Use .accessibilityElement(children: .combine) instead of .ignore with a partial label"
        ),
        WCAGScenarioItem(
            id: 4, checkpointID: .wcag132, category: Category.readingOrderAndVisibility.rawValue,
            appTitle: "Coupon Screen: Invisible Expired Offer Read Aloud",
            checkpoint: "Content that is intended to be hidden from all users is readable with a screen reader.",
            severity: .serious,
            badVoiceOver: "\"FLASH50 — Expired 50% Off Promo\" — Visually hidden via .opacity(0), still read by VoiceOver.",
            goodVoiceOver: "(Skipped cleanly) — Removed from view hierarchy when expired.",
            codeFix: "Use conditional rendering (if isOfferActive { ... }) instead of .opacity(0)"
        ),
        WCAGScenarioItem(
            id: 5, checkpointID: .wcag132, category: Category.readingOrderAndVisibility.rawValue,
            appTitle: "Product Card: Mismatched Sale Price Announcement",
            checkpoint: "Static text displayed and screen reader announcement do not match and intended meaning is changed.",
            severity: .serious,
            badVoiceOver: "\"Price: $199\" — Overridden label announces original price instead of $99 sale price.",
            goodVoiceOver: "\"Sale price $99, Original price $199\" — Matches visual meaning.",
            codeFix: "Match .accessibilityLabel accurately to visual text: \"Sale price $99, Original price $199\""
        ),

        // MARK: - 2. Focus Order & Modal Management (06–12)
        WCAGScenarioItem(
            id: 6, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Shopping Cart: Focus Lost After Item Deletion",
            checkpoint: "Screen reader focus is lost or placed on the wrong element during user interaction or content update.",
            severity: .serious,
            badVoiceOver: "Focus jumps back to top Navigation Bar after deleting an item.",
            goodVoiceOver: "Focus moves smoothly to the next item (or \"Cart is empty\" message).",
            codeFix: "Use @AccessibilityFocusState to shift focus to next item ID after deletion"
        ),
        WCAGScenarioItem(
            id: 7, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Session Timeout: Focus Not Placed Inside Modal",
            checkpoint: "When the modal dialog is activated, screen reader focus is not placed on/in it.",
            severity: .serious,
            badVoiceOver: "Dialog opens visually, but VoiceOver stays stranded on background trigger button.",
            goodVoiceOver: "\"Session Expiring Soon, Heading\" — Focus moves inside dialog on open.",
            codeFix: "Set @AccessibilityFocusState = .dialogTitle when modal opens"
        ),
        WCAGScenarioItem(
            id: 8, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Cookie Consent: VoiceOver Reads Background Content",
            checkpoint: "Screen readers can read content outside the modal dialog.",
            severity: .serious,
            badVoiceOver: "Swiping right escapes the popup and reads background article text.",
            goodVoiceOver: "VoiceOver stays trapped inside the Cookie Consent modal until dismissed.",
            codeFix: "Add .accessibilityAddTraits(.isModal) to the modal container"
        ),
        WCAGScenarioItem(
            id: 9, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Terms Dialog: Focus Not Returned to Trigger Button",
            checkpoint: "When the modal dialog or similar element is closed, screen reader focus is not returned to the triggering element.",
            severity: .serious,
            badVoiceOver: "Closing dialog drops VoiceOver focus to the top of the screen.",
            goodVoiceOver: "\"View Terms & Conditions, Button\" — Focus returns directly to trigger.",
            codeFix: "Restore @AccessibilityFocusState = .triggerButton on dismiss"
        ),
        WCAGScenarioItem(
            id: 10, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Article Reader: 'Back to Top' Focus Mismatch",
            checkpoint: "Screen reader focus does not follow visual focus or move to the intended target, such as with a 'return to top' control.",
            severity: .moderate,
            badVoiceOver: "Screen scrolls visually to top, but VoiceOver stays stuck on bottom button.",
            goodVoiceOver: "Scrolls to top AND moves VoiceOver focus to \"Chapter 1: Introduction\".",
            codeFix: "Combine proxy.scrollTo(\"top\") with @AccessibilityFocusState = .topHeading"
        ),
        WCAGScenarioItem(
            id: 11, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Checkout Stepper: Ghost Focus on Hidden 'Previous' Button",
            checkpoint: "Screen reader focus falls on an interactive element that is hidden or empty.",
            severity: .serious,
            badVoiceOver: "Stops on invisible area and announces \"Previous Step, Button\" on Step 1.",
            goodVoiceOver: "Skips invisible button completely; moves directly to \"Next Step, Button\".",
            codeFix: "Use conditional `if currentStep > 1` instead of `.opacity(0)`"
        ),
        WCAGScenarioItem(
            id: 12, checkpointID: .wcag132, category: Category.focusAndModalManagement.rawValue,
            appTitle: "Live Train Status: Dynamic Alert Banner Reading Order",
            checkpoint: "The correct reading order of dynamically changed content is not programmatically determinable by screen readers.",
            severity: .serious,
            badVoiceOver: "ZStack overlay banner is read LAST after the entire train schedule.",
            goodVoiceOver: "\"Platform Changed to Platform 4\" is read FIRST right below header.",
            codeFix: "Apply .accessibilitySortPriority(1) on the dynamic alert banner"
        )
    ]
}
