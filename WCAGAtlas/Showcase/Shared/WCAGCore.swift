//
//  WCAGCore.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 10/12/26.
//


import SwiftUI

enum Severity: String, CaseIterable {
    case critical = "Critical"
    case serious = "Serious"
    case moderate = "Moderate"

    var color: Color {
        switch self {
        case .critical: .red
        case .serious: .orange
        case .moderate: .blue
        }
    }

    var symbol: String {
        switch self {
        case .critical: "exclamationmark.octagon.fill"
        case .serious:  "exclamationmark.triangle.fill"
        case .moderate: "info.circle.fill"
        }
    }
}

/// Unified scenario model used across every WCAG checkpoint.
struct WCAGScenarioItem: Identifiable {
    let id: Int
    let checkpointID: CheckpointID
    let category: String
    let appTitle: String
    let checkpoint: String
    let severity: Severity
    let badVoiceOver: String
    let goodVoiceOver: String
    let codeFix: String
}

/// Self-contained definition for each WCAG Success Criterion module.
struct CheckpointModule: Identifiable {
    let id: CheckpointID
    let title: String
    let principle: String
    let level: String
    let symbol: String
    let colors: [Color]
    let summary: String
    let scenarios: [WCAGScenarioItem]
    let stageBuilder: (Int, Bool, Binding<String>) -> AnyView

    var isAvailable: Bool { !scenarios.isEmpty }
    var scenarioCount: Int? { scenarios.isEmpty ? nil : scenarios.count }
}
