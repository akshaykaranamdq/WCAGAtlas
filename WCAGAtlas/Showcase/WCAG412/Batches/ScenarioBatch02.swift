//
//  ScenarioBatch02.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//


import SwiftUI

struct ScenarioBatch02: View {
    let scenarioID: Int
    let isGoodMode: Bool
    @Binding var speech: String

    // Interactive States for Scenarios 19–35
    @State private var showAlert = false
    @State private var feedbackNotes = "Great delivery speed!"
    @State private var promoCode = "SAVE20"
    @State private var currentPage = 0
    @State private var selectedCurrency = "USD"
    @State private var checkInDate = Date()
    @State private var uploadProgress = 0.65
    @State private var searchQuery = ""
    @State private var rideTier = 0
    @State private var podcastPosition: Double = 35
    @State private var ticketCount = 2
    @State private var isPushEnabled = true
    @State private var activeTab = 0
    @State private var starRating = 4
    @State private var agreedToTerms = false
    @State private var deliverySpeed = "Same-Day"
    @State private var shirtSize = "Medium"


    // MARK: - Live VoiceOver output (recomputed from current state)
    private var liveSpeech: String {
        let g = isGoodMode
        let tiers = ["Economy", "Premium"]
        let tabs = ["Home", "Explore", "Profile"]
        let date = checkInDate.formatted(date: .abbreviated, time: .omitted)
        switch scenarioID {
        case 19:
            if !showAlert { return "Delete Account, Button" }
            return g ? "Alert, Delete Account?, This action cannot be undone."
                     : "Card appears, but no Alert is announced and focus isn't trapped."
        case 20: return g ? "Customer Feedback, \(feedbackNotes), Text field"
                          : "\(feedbackNotes) — static text, can't be edited."
        case 21: return g ? "Promo Code, \(promoCode.isEmpty ? "Enter code" : promoCode), Text field"
                          : "\(promoCode) — static text, not a text field."
        case 22: return g ? "Onboarding Page, Page \(currentPage + 1) of 4, Adjustable"
                          : "(Dots skipped) — page \(currentPage + 1) of 4 isn't announced."
        case 23: return g ? "Currency, \(selectedCurrency), Pop up button"
                          : "Currency, \(selectedCurrency) — no picker role or adjustable value."
        case 24: return g ? "Check-In Date, \(date), Date picker" : "Check-In Date, \(date) — static text."
        case 25:
            let pct = Int(uploadProgress * 100)
            return g ? "Uploading Presentation.pdf, \(pct)%, Progress"
                     : "Uploading Presentation.pdf — the \(pct)% progress isn't announced."
        case 26: return g ? "Search restaurants, Search field\(searchQuery.isEmpty ? "" : ", \(searchQuery)")"
                          : "Search restaurants — no search field role or keyboard."
        case 27: return g ? "\(tiers[rideTier]), Selected, Button, \(rideTier + 1) of 2"
                          : "\(tiers[rideTier]) — no Button role or Selected state."
        case 28: return g ? "Playback Position, \(Int(podcastPosition))%, Adjustable"
                          : "Episode Position: \(Int(podcastPosition))% — the scrubber can't be adjusted with VoiceOver."
        case 29: return g ? "Tickets: \(ticketCount), Stepper"
                          : "Tickets: \(ticketCount) — the − and + have no Button role."
        case 30: return g ? "Push Alerts, Switch button, \(isPushEnabled ? "On" : "Off")"
                          : "Push Alerts — no Switch role; the \(isPushEnabled ? "On" : "Off") state isn't announced."
        case 31: return g ? "\(tabs[activeTab]), Selected, Tab, \(activeTab + 1) of 3"
                          : "\(tabs[activeTab]) — no Tab role or Selected state."
        case 32: return g ? "Driver Rating, \(starRating) out of 5 stars, Adjustable"
                          : "Star, Image (×5) — the \(starRating)-star rating isn't announced."
        case 33: return g ? "I agree to Terms & Conditions, \(agreedToTerms ? "Checked" : "Unchecked"), Button"
                          : "I agree to Terms & Conditions — the \(agreedToTerms ? "checked" : "unchecked") state isn't announced."
        case 34: return g ? "\(deliverySpeed) Delivery, Selected, Button"
                          : "\(deliverySpeed) Delivery — the Selected state isn't announced."
        case 35: return g ? "T-Shirt Size, \(shirtSize), Button"
                          : "T-Shirt Size: \(shirtSize) — no Button role or value."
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
            case 19:
                // 19. Alert Dialog Look-Alike vs Native Alert
                VStack(alignment: .leading, spacing: 10) {
                    Button("Delete Account", role: .destructive) {
                        showAlert = true
                    }
                    .buttonStyle(.borderedProminent)
                    .alert("Delete Account?", isPresented: Binding(
                        get: { isGoodMode && showAlert },
                        set: { showAlert = $0 }
                    )) {
                        Button("Delete", role: .destructive) { }
                        Button("Cancel", role: .cancel) { }
                    } message: {
                        Text("This action cannot be undone.")
                    }

                    if !isGoodMode && showAlert {
                        VStack(spacing: 8) {
                            Text("Fake Modal: Delete Account?").font(.headline)
                            Text("VoiceOver still swipes background items behind this card.")
                                .font(.caption)
                            Button("Dismiss Fake Modal") { showAlert = false }
                        }
                        .padding()
                        .background(Color.red.opacity(0.15))
                        .cornerRadius(10)
                    }
                }

            case 20:
                // 20. Multi-Line TextEditor Look-Alike
                VStack(alignment: .leading, spacing: 6) {
                    Text("Customer Feedback").font(.caption.bold())
                    if isGoodMode {
                        TextEditor(text: $feedbackNotes)
                            .frame(height: 80)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                            .accessibilityLabel("Customer Feedback")
                    } else {
                        Text(feedbackNotes)
                            .frame(maxWidth: .infinity, minHeight: 80, alignment: .topLeading)
                            .padding(8)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                    }
                }

            case 21:
                // 21. Single-Line TextField Look-Alike
                VStack(alignment: .leading, spacing: 6) {
                    Text("Promo Code").font(.caption.bold())
                    if isGoodMode {
                        TextField("Enter code", text: $promoCode)
                            .textFieldStyle(.roundedBorder)
                            .accessibilityLabel("Promo Code")
                    } else {
                        HStack {
                            Text(promoCode)
                            Spacer()
                        }
                        .padding(8)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(Color.gray.opacity(0.4)))
                    }
                }

            case 22:
                // 22. Page Indicator Look-Alike
                VStack(spacing: 8) {
                    Text("Onboarding Step \(currentPage + 1) of 4")
                        .font(.subheadline.bold())

                    HStack(spacing: 8) {
                        ForEach(0..<4, id: \.self) { index in
                            Circle()
                                .fill(index == currentPage ? Color.blue : Color.gray.opacity(0.3))
                                .frame(width: 10, height: 10)
                        }
                    }
                    .modifier(PageIndicatorAccessibilityModifier(isGood: isGoodMode, page: $currentPage, total: 4))
                }
                .frame(maxWidth: .infinity)

            case 23:
                // 23. Picker Look-Alike
                if isGoodMode {
                    Picker("Currency", selection: $selectedCurrency) {
                        Text("USD ($)").tag("USD")
                        Text("EUR (€)").tag("EUR")
                        Text("INR (₹)").tag("INR")
                    }
                    .pickerStyle(.menu)
                } else {
                    HStack {
                        Text("Currency")
                        Spacer()
                        Text(selectedCurrency).foregroundStyle(.blue)
                    }
                    .onTapGesture {
                        selectedCurrency = selectedCurrency == "USD" ? "EUR" : "USD"
                    }
                }

            case 24:
                // 24. DatePicker Look-Alike
                if isGoodMode {
                    DatePicker("Check-In Date", selection: $checkInDate, displayedComponents: .date)
                } else {
                    HStack {
                        Text("Check-In Date")
                        Spacer()
                        Text(checkInDate.formatted(date: .abbreviated, time: .omitted))
                            .padding(6)
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(6)
                    }
                }

            case 25:
                // 25. Progress Bar Look-Alike
                VStack(alignment: .leading, spacing: 6) {
                    if isGoodMode {
                        ProgressView("Uploading Presentation.pdf", value: uploadProgress)
                    } else {
                        Text("Uploading Presentation.pdf")
                            .font(.subheadline)
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.gray.opacity(0.25))
                                Capsule().fill(Color.blue).frame(width: geo.size.width * uploadProgress)
                            }
                        }
                        .frame(height: 8)
                    }
                }

            case 26:
                // 26. Search Bar Look-Alike
                if isGoodMode {
                    HStack {
                        Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                        TextField("Search restaurants", text: $searchQuery)
                    }
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                    .accessibilityAddTraits(.isSearchField)
                } else {
                    HStack {
                        Image(systemName: "magnifyingglass").foregroundStyle(.secondary)
                        Text("Search restaurants").foregroundStyle(.secondary)
                        Spacer()
                    }
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(10)
                }

            case 27:
                // 27. Segmented Control Look-Alike
                if isGoodMode {
                    Picker("Ride Tier", selection: $rideTier) {
                        Text("Economy").tag(0)
                        Text("Premium").tag(1)
                    }
                    .pickerStyle(.segmented)
                } else {
                    HStack(spacing: 0) {
                        ForEach(["Economy", "Premium"], id: \.self) { tier in
                            let idx = tier == "Economy" ? 0 : 1
                            Text(tier)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                                .background(rideTier == idx ? Color.blue : Color.gray.opacity(0.15))
                                .foregroundStyle(rideTier == idx ? .white : .primary)
                                .onTapGesture { rideTier = idx }
                        }
                    }
                    .cornerRadius(8)
                }

            case 28:
                // 28. Slider Look-Alike (Podcast Scrubber)
                VStack(alignment: .leading, spacing: 6) {
                    Text("Episode Position: \(Int(podcastPosition))%")
                        .font(.caption)
                    if isGoodMode {
                        Slider(value: $podcastPosition, in: 0...100, step: 5) {
                            Text("Playback Position")
                        }
                    } else {
                        GeometryReader { geo in
                            ZStack(alignment: .leading) {
                                Capsule().fill(Color.gray.opacity(0.3)).frame(height: 6)
                                Circle()
                                    .fill(Color.blue)
                                    .frame(width: 20, height: 20)
                                    .offset(x: (geo.size.width - 20) * (podcastPosition / 100))
                            }
                        }
                        .frame(height: 20)
                    }
                }

            case 29:
                // 29. Stepper Look-Alike (Ticket Counter)
                if isGoodMode {
                    Stepper("Tickets: \(ticketCount)", value: $ticketCount, in: 1...10)
                } else {
                    HStack {
                        Text("Tickets: \(ticketCount)")
                        Spacer()
                        HStack(spacing: 16) {
                            Text("-").padding(8).background(Color.gray.opacity(0.2)).cornerRadius(6)
                                .onTapGesture { if ticketCount > 1 { ticketCount -= 1 } }
                            Text("+").padding(8).background(Color.gray.opacity(0.2)).cornerRadius(6)
                                .onTapGesture { ticketCount += 1 }
                        }
                    }
                }

            case 30:
                // 30. Toggle Switch Look-Alike
                if isGoodMode {
                    Toggle("Push Alerts", isOn: $isPushEnabled)
                } else {
                    HStack {
                        Text("Push Alerts")
                        Spacer()
                        ZStack(alignment: isPushEnabled ? .trailing : .leading) {
                            Capsule()
                                .fill(isPushEnabled ? Color.green : Color.gray.opacity(0.3))
                                .frame(width: 50, height: 30)
                            Circle()
                                .fill(.white)
                                .frame(width: 26, height: 26)
                                .padding(2)
                        }
                        .onTapGesture { isPushEnabled.toggle() }
                    }
                }

            case 31:
                // 31. Tab Bar Look-Alike
                HStack {
                    ForEach(["Home", "Explore", "Profile"], id: \.self) { tab in
                        let idx = ["Home", "Explore", "Profile"].firstIndex(of: tab) ?? 0
                        let selected = activeTab == idx
                        VStack(spacing: 4) {
                            Image(systemName: idx == 0 ? "house.fill" : (idx == 1 ? "safari.fill" : "person.fill"))
                            Text(tab).font(.caption2)
                        }
                        .foregroundStyle(selected ? .blue : .secondary)
                        .frame(maxWidth: .infinity)
                        .onTapGesture { activeTab = idx }
                        .accessibilityAddTraits(isGoodMode ? (selected ? [.isButton, .isSelected] : .isButton) : [])
                    }
                }
                .padding(.vertical, 8)
                .background(Color(.systemGray6))
                .cornerRadius(10)
                .accessibilityAddTraits(isGoodMode ? .isTabBar : [])

            case 32:
                // 32. Custom 5-Star Rating Control
                VStack(alignment: .leading, spacing: 6) {
                    Text("Rate Your Driver").font(.subheadline.bold())
                    HStack(spacing: 8) {
                        ForEach(1...5, id: \.self) { star in
                            Image(systemName: star <= starRating ? "star.fill" : "star")
                                .font(.title2)
                                .foregroundStyle(.orange)
                                .onTapGesture { starRating = star }
                        }
                    }
                    .modifier(RatingAccessibilityModifier(isGood: isGoodMode, rating: $starRating))
                }

            case 33:
                // 33. Custom Checkbox
                HStack(spacing: 10) {
                    Image(systemName: agreedToTerms ? "checkmark.square.fill" : "square")
                        .font(.title3)
                        .foregroundStyle(agreedToTerms ? .blue : .secondary)
                    Text("I agree to Terms & Conditions")
                }
                .contentShape(Rectangle())
                .onTapGesture { agreedToTerms.toggle() }
                .modifier(CheckboxAccessibilityModifier(isGood: isGoodMode, isChecked: agreedToTerms))

            case 34:
                // 34. Custom Radio Button Group
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(["Same-Day", "Standard"], id: \.self) { option in
                        let selected = deliverySpeed == option
                        HStack(spacing: 10) {
                            Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                                .foregroundStyle(selected ? .blue : .secondary)
                            Text("\(option) Delivery")
                        }
                        .contentShape(Rectangle())
                        .onTapGesture { deliverySpeed = option }
                        .modifier(RadioAccessibilityModifier(isGood: isGoodMode, isSelected: selected))
                    }
                }

            case 35:
                // 35. Custom Select / Dropdown
                if isGoodMode {
                    Menu {
                        Button("Small") { shirtSize = "Small" }
                        Button("Medium") { shirtSize = "Medium" }
                        Button("Large") { shirtSize = "Large" }
                    } label: {
                        HStack {
                            Text("T-Shirt Size: \(shirtSize)")
                            Spacer()
                            Image(systemName: "chevron.up.chevron.down")
                        }
                        .padding(10)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }
                    .accessibilityLabel("T-Shirt Size")
                    .accessibilityValue(shirtSize)
                } else {
                    HStack {
                        Text("T-Shirt Size: \(shirtSize)")
                        Spacer()
                        Image(systemName: "chevron.down")
                    }
                    .padding(10)
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .onTapGesture {
                        shirtSize = shirtSize == "Medium" ? "Large" : "Medium"
                    }
                }

            default:
                EmptyView()
            }
        }
    }
}

// MARK: - Conditional Accessibility Modifiers for Part 2
private struct PageIndicatorAccessibilityModifier: ViewModifier {
    let isGood: Bool
    @Binding var page: Int
    let total: Int

    func body(content: Content) -> some View {
        if isGood {
            content
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Onboarding Page")
                .accessibilityValue("Page \(page + 1) of \(total)")
                .accessibilityAdjustableAction { direction in
                    if direction == .increment, page < total - 1 { page += 1 }
                    if direction == .decrement, page > 0 { page -= 1 }
                }
        } else {
            content
        }
    }
}

private struct RatingAccessibilityModifier: ViewModifier {
    let isGood: Bool
    @Binding var rating: Int

    func body(content: Content) -> some View {
        if isGood {
            content
                .accessibilityElement(children: .ignore)
                .accessibilityLabel("Driver Rating")
                .accessibilityValue("\(rating) out of 5 stars")
                .accessibilityAdjustableAction { direction in
                    if direction == .increment, rating < 5 { rating += 1 }
                    if direction == .decrement, rating > 1 { rating -= 1 }
                }
        } else {
            content
        }
    }
}

private struct CheckboxAccessibilityModifier: ViewModifier {
    let isGood: Bool
    let isChecked: Bool

    func body(content: Content) -> some View {
        if isGood {
            content
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(.isButton)
                .accessibilityValue(isChecked ? "Checked" : "Unchecked")
        } else {
            content
        }
    }
}

private struct RadioAccessibilityModifier: ViewModifier {
    let isGood: Bool
    let isSelected: Bool

    func body(content: Content) -> some View {
        if isGood {
            content
                .accessibilityElement(children: .combine)
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
        } else {
            content
        }
    }
}
