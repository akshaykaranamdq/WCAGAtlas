//
//  WCAG412DirectoryView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//


import SwiftUI

struct WCAG412DirectoryView: View {
    @State private var selectedSeverity: Severity? = nil
    @Environment(\.dynamicTypeSize) private var typeSize

    private var filteredScenarios: [DemoScenario] {
        ScenarioCatalog.all.filter { selectedSeverity == nil || $0.severity == selectedSeverity }
    }

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 20) {
                introCard
                severityFilter

                ForEach(ScenarioCategory.allCases, id: \.self) { category in
                    let items = filteredScenarios.filter { $0.category == category }
                    if !items.isEmpty {
                        VStack(alignment: .leading, spacing: 10) {
                            HStack(alignment: .firstTextBaseline) {
                                Text(category.rawValue)
                                    .font(.headline)
                                Spacer()
                                Text("\(items.count)")
                                    .font(.subheadline.monospacedDigit())
                                    .foregroundStyle(.secondary)
                            }
                            .accessibilityElement(children: .ignore)
                            .accessibilityLabel("\(category.rawValue), \(items.count) scenarios")
                            .accessibilityAddTraits(.isHeader)
                            .padding(.top, 4)

                            ForEach(items) { scenario in
                                NavigationLink {
                                    ScenarioDetailView(scenario: scenario)
                                } label: {
                                    ScenarioCard(scenario: scenario)
                                }
                                .buttonStyle(TilePressStyle())
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("WCAG 4.1.2")
        .navigationBarTitleDisplayMode(.large)
    }

    private var introCard: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("Name, Role, Value · Level A", systemImage: "person.wave.2.fill")
                .font(.subheadline.bold())
                .foregroundStyle(.tint)
            Text("Every control must expose what it is, what it's called, and its current state to assistive technologies like VoiceOver, Voice Control and Switch Control.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .fixedSize(horizontal: false, vertical: true)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .accessibilityElement(children: .combine)
    }

    // Segmented control truncates at large text sizes, so switch to a menu there.
    @ViewBuilder
    private var severityFilter: some View {
        let picker = Picker("Filter by severity", selection: $selectedSeverity) {
            Text("All (\(ScenarioCatalog.all.count))").tag(Severity?.none)
            ForEach(Severity.allCases, id: \.self) { sev in
                let count = ScenarioCatalog.all.filter { $0.severity == sev }.count
                Text("\(sev.rawValue) (\(count))").tag(Optional(sev))
            }
        }
//        if typeSize.isAccessibilitySize {
            HStack {
                Text("Severity").font(.headline)
                Spacer()
                picker.pickerStyle(.menu)
            }
//        } else {
//            picker.pickerStyle(.segmented)
//        }
    }
}

#Preview {
    NavigationStack { WCAG412DirectoryView() }
}
