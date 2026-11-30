//
//  ScenarioBatch01.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//


import SwiftUI

struct ScenarioBatch01: View {
    let scenarioID: Int
    let isGoodMode: Bool
    @Binding var speech: String

    // Interactive States for Scenarios 1–18
    @State private var brightness: Double = 50
    @State private var isRecording = false
    @State private var accountNumber = ""
    @State private var isLiked = false
    @State private var cropApplied = false
    @State private var statusBanner = ""
    @State private var isSaved = false
    @State private var isDoorLocked = true
    @State private var isNonStop = true
    @State private var isFAQExpanded = false
    @State private var showPopover = false


    // MARK: - Live VoiceOver output (recomputed from current state)
    private var liveSpeech: String {
        let g = isGoodMode
        let b = Int(brightness)
        switch scenarioID {
        case 1: return g ? "Living Room Brightness, \(b)%, Adjustable"
                         : "\(b)%, Adjustable — no name, so the user can't tell what is at \(b)%."
        case 2: return g ? "\(isRecording ? "Stop Recording" : "Start Recording"), Button"
                         : "(Skipped) — the \(isRecording ? "grey" : "red") circle has no name and no Button role."
        case 3:
            let v = accountNumber.isEmpty ? "0019-4829-1029" : accountNumber
            return g ? "Account Number, Text field, \(v)"
                     : "Text field, \(v) — the visible 'Account Number' label is hidden from VoiceOver."
        case 4: return g ? "\(isLiked ? "Remove from Liked Songs" : "Add to Liked Songs"), Button"
                         : "Button — no name; the heart's purpose and \(isLiked ? "liked" : "not liked") state are unknown."
        case 5: return g ? "Crop Photo, Button\(cropApplied ? " — photo cropped" : "")"
                         : "Crop, Image — raw symbol name, no Button role."
        case 6: return g ? "Privacy & Security, Button" : "Privacy & Security — no Button role, sounds like plain text."
        case 7: return g ? "Breaking News: Annual Accessibility Summit, Heading"
                         : "Breaking News: Annual Accessibility Summit, Button — but it isn't tappable."
        case 8: return g ? "Place Order — $24.50, Button" : "Place Order — $24.50 — no Button role, sounds like plain text."
        case 9: return g ? "Tracking ID: TRK-90482" : "Tracking ID: TRK-90482, Button — static text announced as a button."
        case 10: return g ? "App Version 4.2.0 (Build 108)" : "Selected, App Version 4.2.0 (Build 108) — static text with a state."
        case 11: return g ? "Alex Morgan, Flight Itinerary • Confirmation #8821, Button"
                          : "Alex Morgan, Flight Itinerary • Confirmation #8821 — no Button role."
        case 12: return g ? "Read Privacy Policy, Link" : "Read Privacy Policy, Button — opens Safari but says Button."
        case 13:
            if !showPopover { return "Show Event Details, Button" }
            return g ? "Conference Room B • 2:00 PM — focus stays inside the popover."
                     : "Fake Floating Tooltip: Conference Room B — swiping moves focus to the background."
        case 14:
            let label = isSaved ? "Saved in Wishlist" : "Save to Wishlist"
            return g ? "\(label), \(isSaved ? "Saved" : "Not saved"), Button" : "\(label), Button — no state value."
        case 15: return g ? "Front Door, \(isDoorLocked ? "Locked" : "Unlocked"), Button"
                          : "Front Door, Locked, Button\(isDoorLocked ? "" : " — wrong! The door is actually unlocked.")"
        case 16: return g ? "Pay $49.00, Dimmed, Button" : "Pay $49.00, Button — looks disabled but still activates."
        case 17: return g ? "Non-stop Only, \(isNonStop ? "Selected, " : "")Button"
                          : "Non-stop Only, Button\(isNonStop ? " — highlighted, but Selected isn't announced." : "")"
        case 18: return g ? "Shipping & Returns, \(isFAQExpanded ? "Expanded" : "Collapsed"), Button"
                          : "Shipping & Returns, Button — \(isFAQExpanded ? "expanded" : "collapsed") state isn't announced."
        default: return ""
        }
    }

    var body: some View {
        stage
            .onChange(of: liveSpeech, initial: true) { _, new in speech = new }
    }

    private var stage: some View {
        VStack(alignment: .leading, spacing: 12) {
            switch scenarioID {
            case 1:
                // 1. Smart Home Brightness Slider (Missing Name)
                VStack(alignment: .leading, spacing: 8) {
                    Label("Living Room Lamp", systemImage: "lightbulb.fill")
                        .font(.headline)
                        .foregroundStyle(.orange)
                    if isGoodMode {
                        Slider(value: $brightness, in: 0...100, step: 5) {
                            Text("Living Room Brightness")
                        }
                    } else {
                        Slider(value: $brightness, in: 0...100, step: 5) {
                            EmptyView()
                        }
                        .accessibilityLabel("")
                    }
                    Text("Brightness: \(Int(brightness))%")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

            case 2:
                // 2. Voice Memos Record Circle (Missing Both Role & Name)
                VStack(spacing: 12) {
                    Text(isRecording ? "00:04.2 Recording..." : "Tap to Record Voice Memo")
                        .font(.subheadline.monospacedDigit())
                    if isGoodMode {
                        Button {
                            isRecording.toggle()
                        } label: {
                            Circle()
                                .fill(isRecording ? .gray : .red)
                                .frame(width: 56, height: 56)
                                .overlay(
                                    RoundedRectangle(cornerRadius: isRecording ? 4 : 28)
                                        .fill(.white)
                                        .frame(width: isRecording ? 20 : 0, height: isRecording ? 20 : 0)
                                )
                        }
                        .accessibilityLabel(isRecording ? "Stop Recording" : "Start Recording")
                    } else {
                        Circle()
                            .fill(isRecording ? .gray : .red)
                            .frame(width: 56, height: 56)
                            .onTapGesture { isRecording.toggle() }
                    }
                }
                .frame(maxWidth: .infinity)

            case 3:
                // 3. Bank Form Label Association
                VStack(alignment: .leading, spacing: 6) {
                    Text("Account Number")
                        .font(.caption.bold())
                        .accessibilityHidden(!isGoodMode)
                    TextField("0019-4829-1029", text: $accountNumber)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.numberPad)
                        .accessibilityLabel(isGoodMode ? "Account Number" : "")
                }

            case 4:
                // 4. Music Player Heart Button (Missing Button Name)
                HStack(spacing: 12) {
                    RoundedRectangle(cornerRadius: 8)
                        .fill(.indigo.gradient)
                        .frame(width: 48, height: 48)
                        .overlay(Image(systemName: "music.note").foregroundStyle(.white))
                    VStack(alignment: .leading) {
                        Text("Midnight City").font(.headline)
                        Text("M83").font(.caption).foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button {
                        isLiked.toggle()
                    } label: {
                        Image(systemName: isLiked ? "heart.fill" : "heart")
                            .font(.title2)
                            .foregroundStyle(isLiked ? .pink : .secondary)
                    }
                    .accessibilityLabel(isGoodMode ? (isLiked ? "Remove from Liked Songs" : "Add to Liked Songs") : "")
                }

            case 5:
                // 5. Photo Editor Crop Tool (Missing Both Role & Name)
                HStack {
                    Text(cropApplied ? "Photo Cropped (16:9)" : "IMG_2048.JPG")
                        .font(.subheadline)
                    Spacer()
                    if isGoodMode {
                        Button {
                            cropApplied.toggle()
                        } label: {
                            Image(systemName: "crop")
                                .font(.title2)
                                .padding(8)
                        }
                        .accessibilityLabel("Crop Photo")
                    } else {
                        Image(systemName: "crop")
                            .font(.title2)
                            .padding(8)
                            .onTapGesture { cropApplied.toggle() }
                    }
                }

            case 6:
                // 6. Settings Row Missing Role
                if isGoodMode {
                    Button {
                        statusBanner = "Opened Privacy & Security"
                    } label: {
                        HStack {
                            Image(systemName: "lock.shield.fill").foregroundStyle(.blue)
                            Text("Privacy & Security").foregroundStyle(.primary)
                            Spacer()
                            Image(systemName: "chevron.right").foregroundStyle(.secondary)
                        }
                    }
                } else {
                    HStack {
                        Image(systemName: "lock.shield.fill").foregroundStyle(.blue)
                        Text("Privacy & Security")
                        Spacer()
                        Image(systemName: "chevron.right").foregroundStyle(.secondary)
                    }
                    .contentShape(Rectangle())
                    .onTapGesture { statusBanner = "Opened Privacy & Security" }
                }

            case 7:
                // 7. News Reader Headline with Incorrect Role (.isButton)
                VStack(alignment: .leading, spacing: 6) {
                    Text("Breaking News: Annual Accessibility Summit")
                        .font(.headline)
                        .accessibilityAddTraits(isGoodMode ? .isHeader : .isButton)
                    Text("Developers gather to build inclusive mobile apps.")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

            case 8:
                // 8. Food Delivery Checkout CTA Missing Role
                if isGoodMode {
                    Button {
                        statusBanner = "Order Placed!"
                    } label: {
                        Text("Place Order — $24.50")
                            .font(.headline)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 6)
                    }
                    .buttonStyle(.borderedProminent)
                } else {
                    Text("Place Order — $24.50")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .cornerRadius(10)
                        .onTapGesture { statusBanner = "Order Placed!" }
                }

            case 9:
                // 9. Static Tracking ID with Interactive Role
                HStack {
                    Image(systemName: "shippingbox.fill").foregroundStyle(.brown)
                    Text("Tracking ID: TRK-90482")
                        .font(.subheadline.monospaced())
                        .accessibilityAddTraits(isGoodMode ? [] : .isButton)
                }

            case 10:
                // 10. Static App Version with State (.isSelected)
                Text("App Version 4.2.0 (Build 108)")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
                    .accessibilityAddTraits(isGoodMode ? [] : .isSelected)

            case 11:
                // 11. Actionable Mail Row Lacking Role
                if isGoodMode {
                    Button {
                        statusBanner = "Opened Email"
                    } label: {
                        VStack(alignment: .leading, spacing: 4) {
                            Text("Alex Morgan").font(.headline).foregroundStyle(.primary)
                            Text("Flight Itinerary • Confirmation #8821").font(.caption).foregroundStyle(.secondary)
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                } else {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Alex Morgan").font(.headline)
                        Text("Flight Itinerary • Confirmation #8821").font(.caption).foregroundStyle(.secondary)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .contentShape(Rectangle())
                    .onTapGesture { statusBanner = "Opened Email" }
                }

            case 12:
                // 12. External Safari URL without Link Trait
                if isGoodMode {
                    Link("Read Privacy Policy", destination: URL(string: "https://www.w3.org/WAI/")!)
                        .font(.headline)
                } else {
                    Button("Read Privacy Policy") {
                        statusBanner = "Opened Safari via Button (Wrong Role)"
                    }
                    .font(.headline)
                }

            case 13:
                // 13. Popover Look-Alike vs Native Popover
                VStack(alignment: .leading, spacing: 10) {
                    Button("Show Event Details") {
                        showPopover.toggle()
                    }
                    .buttonStyle(.bordered)
                    .popover(isPresented: Binding(
                        get: { isGoodMode && showPopover },
                        set: { showPopover = $0 }
                    )) {
                        Text("Conference Room B • 2:00 PM")
                            .padding()
                            .presentationCompactAdaptation(.popover)
                    }

                    if !isGoodMode && showPopover {
                        Text("Fake Floating Tooltip: Conference Room B (Focus not trapped)")
                            .font(.caption)
                            .padding(10)
                            .background(Color.yellow.opacity(0.25))
                            .cornerRadius(8)
                    }
                }

            case 14:
                // 14. E-Commerce Wishlist Missing State
                Button {
                    isSaved.toggle()
                } label: {
                    Label(isSaved ? "Saved in Wishlist" : "Save to Wishlist",
                          systemImage: isSaved ? "bookmark.fill" : "bookmark")
                }
                .accessibilityValue(isGoodMode ? (isSaved ? "Saved" : "Not saved") : "")

            case 15:
                // 15. Smart Lock Incorrect Hardcoded State
                Button {
                    isDoorLocked.toggle()
                } label: {
                    Label(isDoorLocked ? "Front Door (Locked)" : "Front Door (Unlocked)",
                          systemImage: isDoorLocked ? "lock.fill" : "lock.open.fill")
                        .font(.headline)
                        .foregroundStyle(isDoorLocked ? .green : .orange)
                }
                .accessibilityLabel("Front Door")
                .accessibilityValue(isGoodMode ? (isDoorLocked ? "Locked" : "Unlocked") : "Locked")

            case 16:
                // 16. Disabled State Not Conveyed
                if isGoodMode {
                    Button("Pay $49.00") {
                        statusBanner = "Should not fire"
                    }
                    .buttonStyle(.borderedProminent)
                    .disabled(true)
                } else {
                    Button("Pay $49.00") {
                        statusBanner = "Bug: Disabled button fired!"
                    }
                    .buttonStyle(.borderedProminent)
                    .opacity(0.35)
                }

            case 17:
                // 17. Selected State of Filter Pill Button
                Button {
                    isNonStop.toggle()
                } label: {
                    Text("Non-stop Only")
                        .font(.subheadline.bold())
                        .padding(.horizontal, 14)
                        .padding(.vertical, 8)
                        .background(isNonStop ? Color.blue : Color.gray.opacity(0.2))
                        .foregroundStyle(isNonStop ? .white : .primary)
                        .clipShape(Capsule())
                }
                .accessibilityAddTraits(isGoodMode && isNonStop ? .isSelected : [])

            case 18:
                // 18. Accordion Expand/Collapse State
                VStack(alignment: .leading, spacing: 8) {
                    Button {
                        withAnimation { isFAQExpanded.toggle() }
                    } label: {
                        HStack {
                            Text("Shipping & Returns").font(.headline)
                            Spacer()
                            Image(systemName: isFAQExpanded ? "chevron.up" : "chevron.down")
                        }
                    }
                    .accessibilityValue(isGoodMode ? (isFAQExpanded ? "Expanded" : "Collapsed") : "")

                    if isFAQExpanded {
                        Text("Free express shipping on orders over $35.")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

            default:
                EmptyView()
            }

            if !statusBanner.isEmpty {
                Text("Event: \(statusBanner)")
                    .font(.caption2)
                    .foregroundStyle(.secondary)
            }
        }
    }
}
