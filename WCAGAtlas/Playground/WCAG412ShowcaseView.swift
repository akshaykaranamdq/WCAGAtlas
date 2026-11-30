//
//  WCAG412ShowcaseView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 18/11/26.
//


import SwiftUI

struct WCAG412ShowcaseView: View {
    // Interactive states for the scenarios
    @State private var badName = ""
    @State private var goodName = ""
    @State private var isFavorite = false
    @State private var isDarkMode = false
    @State private var badVolume: Double = 50
    @State private var goodVolume: Double = 50
    @State private var badCoffeeCount = 1
    @State private var goodCoffeeCount = 1
    @State private var selectedTab = 0
    @State private var isFAQOpen = false
    @State private var statusMessage = "Tap any control to test"

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    
                    // Live feedback banner
                    Text("Action: \(statusMessage)")
                        .font(.footnote.bold())
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.blue.opacity(0.1))
                        .cornerRadius(8)
                        .padding(.horizontal)

                    // ==========================================
                    // 1. BUTTON (Name)
                    // ==========================================
                    ControlCard(
                        title: "1. Icon Button (Name)",
                        tip: "Icons have no text. Always give icon-only buttons an .accessibilityLabel."
                    ) {
                        HStack {
                            VoiceOverNote(isGood: false, label: "No Name", speech: "\"Button\"")
                            Spacer()
                            Button { statusMessage = "Bad delete tapped" } label: {
                                Image(systemName: "trash")
                            }
                            .accessibilityLabel("")
                        }

                        Divider()

                        HStack {
                            VoiceOverNote(isGood: true, label: "Clear Name", speech: "\"Delete photo, Button\"")
                            Spacer()
                            Button { statusMessage = "Good delete tapped" } label: {
                                Image(systemName: "trash")
                            }
                            .accessibilityLabel("Delete photo")
                        }
                    }

                    // ==========================================
                    // 2. TEXTFIELD (Name & Value)
                    // ==========================================
                    ControlCard(
                        title: "2. TextField (Name & Value)",
                        tip: "Don't hide visible labels with .accessibilityHidden(true). Link the label clearly."
                    ) {
                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: false, label: "Hidden Label", speech: "\"Text field\" (User doesn't know what to type)")
                            Text("Full Name")
                                .font(.caption)
                                .accessibilityHidden(true) // Mistake!
                            TextField("e.g. Alex", text: $badName)
                                .textFieldStyle(.roundedBorder)
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Exposed Label", speech: "\"Full Name, Text field\"")
                            Text("Full Name")
                                .font(.caption)
                            TextField("e.g. Alex", text: $goodName)
                                .textFieldStyle(.roundedBorder)
                                .accessibilityLabel("Full Name")
                        }
                    }

                    // ==========================================
                    // 3. CUSTOM TAPPABLE VIEW (Role)
                    // ==========================================
                    ControlCard(
                        title: "3. Custom Tappable View (Role)",
                        tip: "Adding .onTapGesture to Text does NOT make it a button for VoiceOver."
                    ) {
                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: false, label: "Text + onTapGesture", speech: "\"Checkout\" (Missing \"Button\" role)")
                            Text("Checkout")
                                .frame(maxWidth: .infinity)
                                .padding(10)
                                .background(Color.red.opacity(0.15))
                                .cornerRadius(8)
                                .onTapGesture { statusMessage = "Bad checkout tapped" }
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "With .isButton Trait", speech: "\"Checkout, Button\"")
                            Text("Checkout")
                                .frame(maxWidth: .infinity)
                                .padding(10)
                                .background(Color.green.opacity(0.15))
                                .cornerRadius(8)
                                .onTapGesture { statusMessage = "Good checkout tapped" }
                                .accessibilityAddTraits(.isButton)
                        }
                    }

                    // ==========================================
                    // 4. LINK VS. BUTTON (Role)
                    // ==========================================
                    ControlCard(
                        title: "4. Link vs. Button (Role)",
                        tip: "Use Link for opening web pages so VoiceOver announces \"Link\" instead of \"Button\"."
                    ) {
                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: false, label: "Button used for URL", speech: "\"Terms of Service, Button\" (Wrong role)")
                            Button("Terms of Service") {
                                statusMessage = "Opened URL with Button"
                            }
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Native Link", speech: "\"Terms of Service, Link\"")
                            Link("Terms of Service", destination: URL(string: "https://example.com")!)
                        }
                    }

                    // ==========================================
                    // 5. TOGGLE / CHECKBOX (State / Value)
                    // ==========================================
                    ControlCard(
                        title: "5. Toggle & Custom Checkbox (Value)",
                        tip: "Users must hear whether a switch or checkbox is On/Off or Checked/Unchecked."
                    ) {
                        HStack {
                            VoiceOverNote(isGood: false, label: "Custom Icon Checkbox", speech: "\"Remember me\" (Never says Checked/Unchecked)")
                            Spacer()
                            HStack {
                                Image(systemName: isFavorite ? "checkmark.square.fill" : "square")
                                Text("Remember me")
                            }
                            .onTapGesture { isFavorite.toggle() }
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Native Toggle", speech: "\"Dark Mode, Switch button, \(isDarkMode ? "On" : "Off")\"")
                            Toggle("Dark Mode", isOn: $isDarkMode)
                        }
                    }

                    // ==========================================
                    // 6. SLIDER (Name & Value)
                    // ==========================================
                    ControlCard(
                        title: "6. Slider (Name & Value)",
                        tip: "Sliders expose percentage automatically, but need a clear label so users know what they are sliding."
                    ) {
                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: false, label: "Unlabeled Slider", speech: "\"\(Int(badVolume))%, Adjustable\" (50% of what?)")
                            Slider(value: $badVolume, in: 0...100, step: 10)
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Labeled Slider", speech: "\"Speaker Volume, \(Int(goodVolume))%, Adjustable\"")
                            Slider(value: $goodVolume, in: 0...100, step: 10) {
                                Text("Speaker Volume")
                            }
                        }
                    }

                    // ==========================================
                    // 7. STEPPER (Name & Value)
                    // ==========================================
                    ControlCard(
                        title: "7. Stepper (Name & Value)",
                        tip: "Custom + and - buttons often forget to announce the updated number."
                    ) {
                        HStack {
                            VoiceOverNote(isGood: false, label: "Custom +/- Buttons", speech: "\"Minus, Button\" / \"Plus, Button\" (Count ignored)")
                            Spacer()
                            HStack(spacing: 12) {
                                Button("-") { if badCoffeeCount > 1 { badCoffeeCount -= 1 } }
                                Text("\(badCoffeeCount)")
                                Button("+") { badCoffeeCount += 1 }
                            }
                        }

                        Divider()

                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Native Stepper", speech: "\"Coffees: \(goodCoffeeCount), Stepper\"")
                            Stepper("Coffees: \(goodCoffeeCount)", value: $goodCoffeeCount, in: 1...10)
                        }
                    }

                    // ==========================================
                    // 8. CUSTOM TABS & ACCORDION (Selected / Expanded State)
                    // ==========================================
                    ControlCard(
                        title: "8. Custom Tabs & Accordion (State)",
                        tip: "Expose .isSelected on active tabs and \"Expanded / Collapsed\" on accordions."
                    ) {
                        // Tabs Example
                        VStack(alignment: .leading, spacing: 8) {
                            VoiceOverNote(isGood: true, label: "Custom Tab with .isSelected", speech: "Active tab says: \"Home, Selected, Button\"")
                            HStack(spacing: 12) {
                                ForEach(["Home", "Profile"], id: \.self) { tab in
                                    let index = tab == "Home" ? 0 : 1
                                    let isSelected = selectedTab == index
                                    Button(tab) {
                                        selectedTab = index
                                    }
                                    .padding(.horizontal, 16)
                                    .padding(.vertical, 8)
                                    .background(isSelected ? Color.blue : Color.gray.opacity(0.2))
                                    .foregroundStyle(isSelected ? .white : .primary)
                                    .cornerRadius(8)
                                    .accessibilityAddTraits(isSelected ? .isSelected : [])
                                }
                            }
                        }

                        Divider()

                        // Accordion Example
                        VStack(alignment: .leading, spacing: 6) {
                            VoiceOverNote(isGood: true, label: "Accordion State", speech: "\"Shipping Info, \(isFAQOpen ? "Expanded" : "Collapsed"), Button\"")
                            Button {
                                withAnimation { isFAQOpen.toggle() }
                            } label: {
                                HStack {
                                    Text("Shipping Info")
                                    Spacer()
                                    Image(systemName: isFAQOpen ? "chevron.up" : "chevron.down")
                                }
                            }
                            .accessibilityValue(isFAQOpen ? "Expanded" : "Collapsed")

                            if isFAQOpen {
                                Text("Ships within 2 business days.")
                                    .font(.caption)
                                    .foregroundStyle(.secondary)
                            }
                        }
                    }

                    // ==========================================
                    // 9. DISABLED BUTTON (State)
                    // ==========================================
                    ControlCard(
                        title: "9. Disabled State (State)",
                        tip: "Fading a button with .opacity(0.4) only fools sighted users. Use .disabled(true)."
                    ) {
                        HStack {
                            VoiceOverNote(isGood: false, label: "Opacity Only", speech: "\"Submit, Button\" (Still clickable!)")
                            Spacer()
                            Button("Submit") { statusMessage = "Disabled button clicked!" }
                                .opacity(0.4)
                        }

                        Divider()

                        HStack {
                            VoiceOverNote(isGood: true, label: "Real .disabled(true)", speech: "\"Submit, Dimmed, Button\"")
                            Spacer()
                            Button("Submit") { statusMessage = "Won't run" }
                                .disabled(true)
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("All Controls: 4.1.2")
        }
    }
}

// MARK: - Helper Views for Clean Teaching UI

struct ControlCard<Content: View>: View {
    let title: String
    let tip: String
    @ViewBuilder let content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(title)
                .font(.headline)
            Text(tip)
                .font(.caption)
                .foregroundStyle(.secondary)

            VStack(alignment: .leading, spacing: 12) {
                content
            }
            .padding()
            .background(Color(.secondarySystemBackground))
            .cornerRadius(12)
        }
        .padding(.horizontal)
    }
}

struct VoiceOverNote: View {
    let isGood: Bool
    let label: String
    let speech: String

    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text("\(isGood ? "✅" : "❌") \(label)")
                .font(.subheadline.bold())
            Text("VoiceOver: \(speech)")
                .font(.caption2)
                .foregroundStyle(isGood ? .green : .red)
        }
    }
}

#Preview {
    WCAG412ShowcaseView()
}
