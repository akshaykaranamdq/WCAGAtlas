//
//  CheckpointDirectoryView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//


import SwiftUI

struct CheckpointDirectoryView: View {
    let module: CheckpointModule
    @State private var selectedSeverity: Severity? = nil
    @State private var selectedScenarioID: Int? = nil

    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private var filteredScenarios: [WCAGScenarioItem] {
        module.scenarios.filter { item in
            selectedSeverity == nil || item.severity == selectedSeverity
        }
    }

    private var orderedCategories: [String] {
        var seen = Set<String>()
        return filteredScenarios.compactMap { item in
            seen.insert(item.category).inserted ? item.category : nil
        }
    }

    private var activeScenario: WCAGScenarioItem? {
        if let id = selectedScenarioID,
           let match = filteredScenarios.first(where: { $0.id == id }) {
            return match
        }
        return filteredScenarios.first
    }

    var body: some View {
        Group {
            if horizontalSizeClass == .regular {
                // Unfolded iPhone Duo / Split View: Side-by-side Master-Detail
                HStack(spacing: 0) {
                    scenarioListScrollView(isSplitMode: true)
                        .frame(maxWidth: .infinity)

                    Divider()

                    Group {
                        if let scenario = activeScenario {
                            ScenarioDetailView(scenario: scenario, isEmbeddedInSplit: true)
                                .id(scenario.id)
                        } else {
                            ContentUnavailableView(
                                "No Scenarios",
                                systemImage: "line.3.horizontal.decrease.circle",
                                description: Text("Adjust the severity filter to view scenarios.")
                            )
                        }
                    }
                    .frame(maxWidth: .infinity)
                }
            } else {
                // Standard iPhones & Closed iPhone Duo: Classic single-column push navigation
                scenarioListScrollView(isSplitMode: false)
            }
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle("WCAG \(module.id.rawValue)")
        .navigationBarTitleDisplayMode(horizontalSizeClass == .regular ? .inline : .large)
        .onAppear {
            if selectedScenarioID == nil {
                selectedScenarioID = module.scenarios.first?.id
            }
        }
    }

    @ViewBuilder
    private func scenarioListScrollView(isSplitMode: Bool) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                // 1. Criterion Summary Card
                VStack(alignment: .leading, spacing: 8) {
                    Label("\(module.title) • Level \(module.level)", systemImage: module.symbol)
                        .font(.headline)
                        .foregroundStyle(.blue)

                    Text(module.summary)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .accessibilityElement(children: .combine)

                // 2. Severity Menu Filter Row
                HStack {
                    Text("Severity")
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)
                    Spacer()
                    Menu {
                        Button {
                            selectedSeverity = nil
                        } label: {
                            Label("All (\(module.scenarios.count))", systemImage: "line.3.horizontal.decrease.circle")
                        }
                        ForEach(Severity.allCases, id: \.self) { sev in
                            let count = module.scenarios.filter { $0.severity == sev }.count
                            if count > 0 {
                                Button {
                                    selectedSeverity = sev
                                } label: {
                                    Label("\(sev.rawValue) (\(count))", systemImage: sev.symbol)
                                }
                            }
                        }
                    } label: {
                        HStack(spacing: 4) {
                            Text(selectedSeverity == nil
                                 ? "All (\(module.scenarios.count))"
                                 : "\(selectedSeverity!.rawValue) (\(filteredScenarios.count))")
                            Image(systemName: "chevron.up.chevron.down")
                                .font(.caption.bold())
                        }
                        .font(.body.weight(.medium))
                        .foregroundStyle(.blue)
                    }
                }
                .padding(.horizontal, 4)

                // 3. Categorized Scenario Cards
                ForEach(orderedCategories, id: \.self) { categoryTitle in
                    let items = filteredScenarios.filter { $0.category == categoryTitle }
                    if !items.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text(categoryTitle)
                                    .font(.headline)
                                    .accessibilityAddTraits(.isHeader)
                                Spacer()
                                Text("\(items.count)")
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                            .padding(.horizontal, 4)

                            ForEach(items) { scenario in
                                if isSplitMode {
                                    Button {
                                        selectedScenarioID = scenario.id
                                    } label: {
                                        ScenarioCard(
                                            scenario: scenario,
                                            isSelected: activeScenario?.id == scenario.id
                                        )
                                    }
                                    .buttonStyle(TilePressStyle())
                                    .accessibilityAddTraits(activeScenario?.id == scenario.id ? .isSelected : [])
                                } else {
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
            }
            .padding()
        }
    }
}
