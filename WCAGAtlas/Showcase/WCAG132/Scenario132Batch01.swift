//
//  Scenario132Batch01.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 10/12/26.
//


import SwiftUI

struct Scenario132Batch01: View {
    let scenarioID: Int
    let isGoodMode: Bool
    @Binding var speech: String

    enum DemoFocusTarget: Hashable {
        case item(String)
        case emptyCart
        case modalTitle
        case modalTrigger
        case topHeading
    }
    @AccessibilityFocusState private var focusTarget: DemoFocusTarget?

    @State private var cartItems = ["Wireless Mouse", "USB-C Hub", "Laptop Stand"]
    @State private var showSessionModal = false
    @State private var showCookieModal = false
    @State private var showTermsModal = false
    @State private var checkoutStep = 1
    @State private var showPlatformAlert = false

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            switch scenarioID {
            case 1:
                // 01. Boarding Pass Reading Order
                if isGoodMode {
                    HStack(spacing: 24) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Departure").font(.caption).foregroundStyle(.secondary)
                            Text("HYD").font(.title2.bold())
                        }
                        .accessibilityElement(children: .combine)

                        Image(systemName: "airplane")
                            .foregroundStyle(.blue)
                            .accessibilityHidden(true)

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Arrival").font(.caption).foregroundStyle(.secondary)
                            Text("BLR").font(.title2.bold())
                        }
                        .accessibilityElement(children: .combine)
                    }
                } else {
                    VStack(alignment: .leading, spacing: 6) {
                        HStack(spacing: 40) {
                            Text("Departure").font(.caption).foregroundStyle(.secondary)
                            Text("Arrival").font(.caption).foregroundStyle(.secondary)
                        }
                        HStack(spacing: 48) {
                            Text("HYD").font(.title2.bold())
                            Text("BLR").font(.title2.bold())
                        }
                    }
                }

            case 2:
                // 02. Informative Static Text Hidden via .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text("Order Subtotal")
                        Spacer()
                        Text("₹2,499")
                    }
                    Text("You saved ₹500 on this order!")
                        .font(.subheadline.bold())
                        .foregroundStyle(.green)
                        .padding(8)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.green.opacity(0.12))
                        .cornerRadius(8)
                        .accessibilityHidden(!isGoodMode)
                }

            case 3:
                // 03. Informative Static Text Swallowed by Parent .ignore
                if isGoodMode {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Flight AI-504")
                            .font(.headline)
                        Text("Gate B12 • Delayed 20 mins")
                            .font(.subheadline)
                            .foregroundStyle(.orange)
                    }
                    .accessibilityElement(children: .combine)
                } else {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Flight AI-504")
                            .font(.headline)
                        Text("Gate B12 • Delayed 20 mins")
                            .font(.subheadline)
                            .foregroundStyle(.orange)
                    }
                    .accessibilityElement(children: .ignore)
                    .accessibilityLabel("Flight AI-504")
                }

            case 4:
                // 04. Content Intended to Be Hidden Still Read by VoiceOver
                VStack(alignment: .leading, spacing: 8) {
                    Text("Active Offers")
                        .font(.headline)

                    if isGoodMode {
                        Text("No active promo codes right now.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                    } else {
                        ZStack(alignment: .leading) {
                            Text("No active promo codes right now.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                            Text("FLASH50 — Expired 50% Off Promo")
                                .opacity(0)
                        }
                    }
                }

            case 5:
                // 05. Static Text vs VoiceOver Announcement Mismatch
                HStack(spacing: 12) {
                    Text("$99")
                        .font(.title2.bold())
                        .foregroundStyle(.green)
                    Text("$199")
                        .font(.subheadline)
                        .strikethrough()
                        .foregroundStyle(.secondary)
                }
                .accessibilityElement(children: .ignore)
                .accessibilityLabel(isGoodMode ? "Sale price $99, Original price $199" : "Price: $199")

            case 6:
                // 06. Focus Lost After Deleting Item
                VStack(alignment: .leading, spacing: 10) {
                    HStack {
                        Text("Cart Items (\(cartItems.count))").font(.headline)
                        Spacer()
                        if cartItems.count < 3 {
                            Button("Reset") {
                                cartItems = ["Wireless Mouse", "USB-C Hub", "Laptop Stand"]
                                speech = "Cart reset to 3 items"
                            }
                            .font(.caption)
                        }
                    }

                    if cartItems.isEmpty {
                        Text("Your cart is empty.")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                            .accessibilityFocused($focusTarget, equals: .emptyCart)
                    } else {
                        ForEach(Array(cartItems.enumerated()), id: \.element) { index, item in
                            HStack {
                                Text(item)
                                    .accessibilityFocused($focusTarget, equals: .item(item))
                                Spacer()
                                Button(role: .destructive) {
                                    let nextItem = index + 1 < cartItems.count ? cartItems[index + 1] : (index > 0 ? cartItems[index - 1] : nil)
                                    cartItems.remove(at: index)
                                    if isGoodMode {
                                        if let next = nextItem {
                                            focusTarget = .item(next)
                                            speech = next
                                        } else {
                                            focusTarget = .emptyCart
                                            speech = "Your cart is empty."
                                        }
                                    } else {
                                        speech = "Back, Button (focus jumped to navigation bar)"
                                    }
                                } label: {
                                    Image(systemName: "trash")
                                }
                                .accessibilityLabel("Delete \(item)")
                            }
                            .padding(.vertical, 4)
                        }
                    }
                }

            case 7:
                // 07. Focus Not Placed Inside Modal on Activation
                VStack(alignment: .leading, spacing: 12) {
                    Button("Simulate Session Timeout") {
                        showSessionModal = true
                        if isGoodMode {
                            focusTarget = .modalTitle
                            speech = "Session Expiring Soon, Heading"
                        } else {
                            speech = "Simulate Session Timeout, Button (focus stayed behind modal)"
                        }
                    }
                    .buttonStyle(.borderedProminent)

                    if showSessionModal {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Session Expiring Soon")
                                .font(.headline)
                                .accessibilityAddTraits(.isHeader)
                                .accessibilityFocused($focusTarget, equals: .modalTitle)
                            Text("You will be logged out in 60 seconds.")
                                .font(.caption)
                            Button("Stay Signed In") {
                                showSessionModal = false
                                speech = "Session extended"
                            }
                            .buttonStyle(.bordered)
                        }
                        .padding()
                        .background(Color.orange.opacity(0.15))
                        .cornerRadius(10)
                    }
                }

            case 8:
                // 08. VoiceOver Reads Content Outside Modal
                VStack(alignment: .leading, spacing: 12) {
                    Button(showCookieModal ? "Cookie Dialog Open" : "Open Cookie Consent") {
                        showCookieModal = true
                        speech = isGoodMode
                            ? "Cookie Preferences (trapped inside modal)"
                            : "Cookie Preferences — swipe right escapes to Background Article"
                    }
                    .buttonStyle(.bordered)

                    Text("Background Article: Welcome to our daily tech digest...")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    if showCookieModal {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Cookie Preferences")
                                .font(.headline)
                            Text("We use cookies to personalize your experience.")
                                .font(.caption)
                            Button("Accept All") {
                                showCookieModal = false
                                speech = "Cookies accepted"
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                        .accessibilityAddTraits(isGoodMode ? .isModal : [])
                    }
                }

            case 9:
                // 09. Focus Not Returned to Trigger When Modal Closes
                VStack(alignment: .leading, spacing: 12) {
                    Button("View Terms & Conditions") {
                        showTermsModal = true
                        speech = "Terms & Conditions dialog opened"
                    }
                    .buttonStyle(.bordered)
                    .accessibilityFocused($focusTarget, equals: .modalTrigger)

                    if showTermsModal {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Terms & Conditions")
                                .font(.headline)
                            Text("By continuing, you agree to our standard service terms.")
                                .font(.caption)
                            Button("Close Terms") {
                                showTermsModal = false
                                if isGoodMode {
                                    focusTarget = .modalTrigger
                                    speech = "View Terms & Conditions, Button"
                                } else {
                                    speech = "Scenario 09, Heading (focus lost to top)"
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                        .padding()
                        .background(Color.blue.opacity(0.12))
                        .cornerRadius(10)
                    }
                }

            case 10:
                // 10. Return to Top Focus Mismatch
                ScrollViewReader { proxy in
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Chapter 1: Introduction")
                            .font(.headline)
                            .id("topHeading")
                            .accessibilityFocused($focusTarget, equals: .topHeading)

                        Text("Scroll down or tap 'Back to Top' below to test whether VoiceOver focus follows visual scroll.")
                            .font(.caption)
                            .foregroundStyle(.secondary)

                        Button("Back to Top ↑") {
                            withAnimation {
                                proxy.scrollTo("topHeading", anchor: .top)
                            }
                            if isGoodMode {
                                focusTarget = .topHeading
                                speech = "Chapter 1: Introduction"
                            } else {
                                speech = "Back to Top, Button (focus stayed at bottom)"
                            }
                        }
                        .buttonStyle(.bordered)
                    }
                }

            case 11:
                // 11. Ghost Focus on Hidden Interactive Element
                VStack(alignment: .leading, spacing: 10) {
                    Text("Checkout Step \(checkoutStep) of 2")
                        .font(.headline)

                    HStack {
                        if isGoodMode {
                            if checkoutStep > 1 {
                                Button("Previous Step") {
                                    checkoutStep -= 1
                                    speech = "Checkout Step 1 of 2"
                                }
                                .buttonStyle(.bordered)
                            }
                        } else {
                            Button("Previous Step") {
                                if checkoutStep > 1 { checkoutStep -= 1 }
                            }
                            .buttonStyle(.bordered)
                            .opacity(checkoutStep > 1 ? 1 : 0)
                        }

                        Spacer()

                        Button(checkoutStep == 1 ? "Next Step" : "Finish") {
                            checkoutStep = checkoutStep == 1 ? 2 : 1
                            speech = checkoutStep == 2
                                ? "Checkout Step 2 of 2"
                                : (isGoodMode ? "Step 1 — Next Step, Button" : "Step 1 — hidden Previous Step still focusable!")
                        }
                        .buttonStyle(.borderedProminent)
                    }
                }

            case 12:
                // 12. Dynamic Content Reading Order (Sort Priority)
                ZStack(alignment: .bottom) {
                    VStack(alignment: .leading, spacing: 8) {
                        HStack {
                            Text("Train 12723 • Telangana Express")
                                .font(.headline)
                            Spacer()
                            Button("Refresh") {
                                showPlatformAlert.toggle()
                                if showPlatformAlert {
                                    speech = isGoodMode
                                        ? "Alert: Platform Changed to Platform 4 (read first)"
                                        : "Train 12723... (alert banner read last)"
                                } else {
                                    speech = ""
                                }
                            }
                            .font(.caption)
                            .buttonStyle(.bordered)
                        }

                        Text("Scheduled Departure: 06:25 AM")
                            .font(.subheadline)
                            .foregroundStyle(.secondary)

                        if showPlatformAlert {
                            Spacer().frame(height: 36)
                        }
                    }

                    if showPlatformAlert {
                        Text("⚠️ Alert: Platform Changed to Platform 4")
                            .font(.caption.bold())
                            .padding(8)
                            .frame(maxWidth: .infinity)
                            .background(Color.red.opacity(0.18))
                            .foregroundStyle(.red)
                            .cornerRadius(8)
                            .accessibilitySortPriority(isGoodMode ? 1 : 0)
                    }
                }

            default:
                EmptyView()
            }
        }
    }
}
