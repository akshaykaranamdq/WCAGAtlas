//
//  NativeADL412ScenariosView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 24/11/26.
//


import SwiftUI

struct NativeIDL412ScenariosView: View {

    @State private var textInput = ""
    @State private var isOn = false
    @State private var isSelectedPill = true
    @State private var isExpanded = false
    @State private var isChecked = false
    @State private var radioChoice = "Standard"
    @State private var selectedSize = "Medium"
    @State private var sliderVal: Double = 40
    @State private var stepperVal = 2
    @State private var selectedSegment = 0
    @State private var selectedDate = Date()
    @State private var showAlert = false
    @State private var showPopover = false
    @State private var searchText = ""

    var body: some View {
        NavigationStack {
            List {
                // MARK: - A. Missing Name, Role, State
                Section("A. Name, Role & Basic State") {
                    // 1. Missing Name
                    Button { } label: { Image(systemName: "bell") }
                        .accessibilityLabel("") // ❌ Missing name
                    Button { } label: { Image(systemName: "bell") }
                        .accessibilityLabel("Notifications") // ✅ Has name

                    // 2. Missing Role
                    Text("❌ Tap Text (Missing Role)")
                        .onTapGesture { }
                    Button("✅ Native Button (Has Role)") { }

                    // 3. Missing Both Role & Name
                    Circle().fill(.red).frame(width: 28, height: 28)
                        .onTapGesture { } // ❌ No role, no name
                    Button { } label: { Circle().fill(.green).frame(width: 28, height: 28) }
                        .accessibilityLabel("Start recording") // ✅ Role + Name

                    // 4. Form Label Association
                    VStack(alignment: .leading) {
                        Text("❌ Hidden Label").accessibilityHidden(true)
                        TextField("Placeholder only", text: $textInput)
                    }
                    VStack(alignment: .leading) {
                        Text("✅ Exposed Label")
                        TextField("Enter city", text: $textInput)
                            .accessibilityLabel("City")
                    }

                    // 8. Disabled State
                    Button("❌ Faded Only (Still Active)") { }
                        .opacity(0.4)
                    Button("✅ Programmatically Disabled") { }
                        .disabled(true)
                }

                // MARK: - B. Selected, Expanded, Static Text, Safari Link
                Section("B. States, Static Text & Links") {
                    // 12. Selected State on Button
                    Button("❌ Filter Pill (No Selected State)") { isSelectedPill.toggle() }
                    Button("✅ Filter Pill (With .isSelected)") { isSelectedPill.toggle() }
                        .accessibilityAddTraits(isSelectedPill ? .isSelected : [])

                    // 13. Expand / Collapse State
                    Button("✅ Accordion (\(isExpanded ? "Open" : "Closed"))") {
                        isExpanded.toggle()
                    }
                    .accessibilityValue(isExpanded ? "Expanded" : "Collapsed")

                    // 14 & 15. Informative Text with Wrong Role / State
                    Text("❌ Static Text with Fake Button Role")
                        .accessibilityAddTraits(.isButton)
                    Text("❌ Static Text with Fake Selected State")
                        .accessibilityAddTraits(.isSelected)
                    Text("✅ Plain Informative Text")

                    // 17. Opens Safari without Link Trait
                    Button("❌ Open Website (Button Trait)") { }
                    Link("✅ Open Website (Link Trait)", destination: URL(string: "https://apple.com")!)
                }

                // MARK: - C. "Looks Like X, Doesn't Behave Like X"
                Section("C. Native vs. Fake Look-Alikes") {
                    // 18. Alert Dialog
                    Button("✅ Trigger Native Alert") { showAlert = true }
                        .alert("Confirm Action", isPresented: $showAlert) {
                            Button("OK", role: .cancel) { }
                        }

                    // 22. Date Picker
                    DatePicker("✅ Native DatePicker", selection: $selectedDate, displayedComponents: .date)

                    // 23. Popover
                    Button("✅ Show Native Popover") { showPopover = true }
                        .popover(isPresented: $showPopover) {
                            Text("Popover Content").padding()
                        }

                    // 24. Progress Bar
                    ProgressView("✅ Native ProgressView", value: 0.65)

                    // 26. Segmented Control
                    Picker("✅ Segmented Control", selection: $selectedSegment) {
                        Text("Day").tag(0)
                        Text("Week").tag(1)
                    }
                    .pickerStyle(.segmented)

                    // 27. Slider
                    Slider(value: $sliderVal, in: 0...100) {
                        Text("✅ Native Slider")
                    }

                    // 28. Stepper
                    Stepper("✅ Native Stepper: \(stepperVal)", value: $stepperVal, in: 1...10)

                    // 29. Toggle Switch
                    Toggle("✅ Native Toggle Switch", isOn: $isOn)
                }

                // MARK: - D. Custom Controls (Checkbox, Radio, Select)
                Section("D. Custom Controls") {
                    // 32. Custom Checkbox
                    HStack {
                        Image(systemName: isChecked ? "checkmark.square.fill" : "square")
                        Text("✅ Custom Checkbox")
                    }
                    .onTapGesture { isChecked.toggle() }
                    .accessibilityElement(children: .combine)
                    .accessibilityAddTraits(.isButton)
                    .accessibilityValue(isChecked ? "Checked" : "Unchecked")

                    // 33. Custom Radio Group
                    ForEach(["Standard", "Express"], id: \.self) { option in
                        let selected = radioChoice == option
                        HStack {
                            Image(systemName: selected ? "largecircle.fill.circle" : "circle")
                            Text("✅ Radio: \(option)")
                        }
                        .onTapGesture { radioChoice = option }
                        .accessibilityElement(children: .combine)
                        .accessibilityAddTraits(selected ? [.isButton, .isSelected] : .isButton)
                    }

                    // 34. Custom Select / Dropdown
                    Menu {
                        Button("Small") { selectedSize = "Small" }
                        Button("Medium") { selectedSize = "Medium" }
                        Button("Large") { selectedSize = "Large" }
                    } label: {
                        HStack {
                            Text("✅ Custom Select: \(selectedSize)")
                            Spacer()
                            Image(systemName: "chevron.up.chevron.down")
                        }
                    }
                    .accessibilityLabel("Shirt Size")
                    .accessibilityValue(selectedSize)
                }
            }
            .searchable(text: $searchText, prompt: "✅ Native Search Bar")
            .navigationTitle("All 4.1.2 Checkpoints")
        }
    }
}

#Preview {
    NativeIDL412ScenariosView()
}
