//
//  WCAG412DirectoryView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 25/11/26.
//

import SwiftUI

struct ScenarioDetailView: View {
    let scenario: DemoScenario
    @State private var isGoodMode = false
    @State private var liveSpeech = ""

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                // 1. Header Card
                VStack(alignment: .leading, spacing: 8) {
                    Text("WCAG 4.1.2 • \(scenario.category.rawValue)")
                        .font(.caption.bold())
                        .foregroundStyle(.secondary)
                    SeverityBadge(severity: scenario.severity)

                    Text(scenario.appTitle)
                        .font(.title3.bold())
                        .accessibilityAddTraits(.isHeader)

                    Text(scenario.checkpoint)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color(.secondarySystemBackground))
                .cornerRadius(12)

                // 2. Live Broken vs Accessible Toggle
                Picker("Mode", selection: $isGoodMode) {
                    Text("❌ Broken").tag(false)
                    Text("✅ Accessible").tag(true)
                }
                .pickerStyle(.segmented)

                // 3. Interactive Real-World App Stage
                VStack(alignment: .leading, spacing: 10) {
                    Text("Interactive demo")
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)

                    Group {
                        if scenario.id <= 18 {
                            ScenarioBatch01(scenarioID: scenario.id, isGoodMode: isGoodMode, speech: $liveSpeech)
                        } else {
                            ScenarioBatch02(scenarioID: scenario.id, isGoodMode: isGoodMode, speech: $liveSpeech)
                        }
                    }
                    .padding()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(Color(.systemBackground))
                    .cornerRadius(14)
                    .shadow(color: .black.opacity(0.06), radius: 8, x: 0, y: 2)
                    .overlay(
                        RoundedRectangle(cornerRadius: 14)
                            .stroke(isGoodMode ? Color.green.opacity(0.5) : Color.red.opacity(0.5), lineWidth: 1.5)
                    )
                }

                // 4. VoiceOver Speech Card
                VStack(alignment: .leading, spacing: 8) {
                    Label {
                        Text(isGoodMode ? "VoiceOver speaks (accessible)" : "VoiceOver speaks (broken)")
                            .foregroundStyle(.primary)
                    } icon: {
                        Image(systemName: isGoodMode ? "checkmark.circle.fill" : "xmark.octagon.fill")
                            .foregroundStyle(isGoodMode ? .green : .red)
                    }
                    .font(.headline)
                    .accessibilityAddTraits(.isHeader)

                    // Live: updates as you interact with the demo above
                    Text(liveSpeech.isEmpty ? (isGoodMode ? scenario.goodVoiceOver : scenario.badVoiceOver) : "“\(liveSpeech)”")
                        .font(.body.weight(.medium))
                        .contentTransition(.interpolate)
                        .animation(.default, value: liveSpeech)
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background((isGoodMode ? Color.green : Color.red).opacity(0.08))
                .cornerRadius(12)

                // 5. SwiftUI Fix Snippet
                VStack(alignment: .leading, spacing: 6) {
                    Text("SwiftUI fix")
                        .font(.headline)
                        .accessibilityAddTraits(.isHeader)

                    Text(scenario.codeFix)
                        .font(.callout.monospaced())
                        .textSelection(.enabled)
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(8)
                }
            }
            .padding()
        }
        .background(Color(.systemGroupedBackground))
        .navigationTitle(String(format: "Scenario %02d", scenario.id))
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Severity badge
struct SeverityBadge: View {
    let severity: Severity
    var body: some View {
        Label {
            Text(severity.rawValue).foregroundStyle(.primary)
        } icon: {
            Image(systemName: severity.symbol).foregroundStyle(severity.color)
        }
        .font(.caption.bold())
        .padding(.horizontal, 8)
        .padding(.vertical, 4)
        .background(severity.color.opacity(0.15), in: Capsule())
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Severity: \(severity.rawValue)")
    }
}

// MARK: - Scenario card
struct ScenarioCard: View {
    let scenario: DemoScenario
    @Environment(\.dynamicTypeSize) private var typeSize
    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        let layout = typeSize.isAccessibilitySize
            ? AnyLayout(VStackLayout(alignment: .leading, spacing: 10))
            : AnyLayout(HStackLayout(alignment: .top, spacing: 14))

        layout {
            Text(String(format: "%02d", scenario.id))
                .font(.headline.monospacedDigit())
                .foregroundStyle(scenario.severity.color)
                .frame(minWidth: 44, minHeight: 44)
                .background(scenario.severity.color.opacity(0.12), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                Text(scenario.appTitle)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)
                Text(scenario.checkpoint)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.leading)
                    .lineLimit(typeSize.isAccessibilitySize ? nil : 2)
                SeverityBadge(severity: scenario.severity)
                    .padding(.top, 2)
            }

            if !typeSize.isAccessibilitySize {
                Spacer(minLength: 0)
                Image(systemName: "chevron.right")
                    .font(.footnote.bold())
                    .foregroundStyle(.tertiary)
                    .padding(.top, 4)
            }
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .strokeBorder(contrast == .increased ? Color.primary : .clear, lineWidth: 2)
        )
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        // One focus stop for VoiceOver / Switch Control, with a clear spoken summary.
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Scenario \(scenario.id). \(scenario.appTitle)")
        .accessibilityValue("Severity \(scenario.severity.rawValue). \(scenario.checkpoint)")
        .accessibilityHint("Opens the broken and accessible demo")
        .accessibilityInputLabels([scenario.appTitle, "Scenario \(scenario.id)"])
    }
}
