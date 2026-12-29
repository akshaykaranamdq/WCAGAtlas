//
//  CheckpointRegistry.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 10/12/26.
//


import SwiftUI

enum CheckpointID: String, CaseIterable, Identifiable {
    case wcag412 = "4.1.2"
    case wcag132 = "1.3.2"
    case wcag111 = "1.1.1"
    case wcag131 = "1.3.1"
    case wcag143 = "1.4.3"
    case wcag246 = "2.4.6"
    case wcag258 = "2.5.8"

    var id: String { rawValue }

    var module: CheckpointModule {
        switch self {
        case .wcag412:
            return WCAG412Module.definition
        case .wcag132:
            return WCAG132Module.definition

        // Upcoming checkpoints (automatically hidden until scenarios are added)
        case .wcag111:
            return CheckpointModule(
                id: self, title: "Non-text Content", principle: "Perceivable", level: "A",
                symbol: "photo.fill", colors: [.orange, .pink, .purple],
                summary: "", scenarios: [], stageBuilder: { _, _, _ in AnyView(EmptyView()) }
            )
        case .wcag131:
            return CheckpointModule(
                id: self, title: "Info & Relationships", principle: "Perceivable", level: "A",
                symbol: "list.bullet.indent", colors: [.teal, .blue, .indigo],
                summary: "", scenarios: [], stageBuilder: { _, _, _ in AnyView(EmptyView()) }
            )
        case .wcag143:
            return CheckpointModule(
                id: self, title: "Contrast (Minimum)", principle: "Perceivable", level: "AA",
                symbol: "circle.lefthalf.filled", colors: [.purple, .indigo, .cyan],
                summary: "", scenarios: [], stageBuilder: { _, _, _ in AnyView(EmptyView()) }
            )
        case .wcag246:
            return CheckpointModule(
                id: self, title: "Headings & Labels", principle: "Operable", level: "AA",
                symbol: "textformat.size", colors: [.pink, .orange, .yellow],
                summary: "", scenarios: [], stageBuilder: { _, _, _ in AnyView(EmptyView()) }
            )
        case .wcag258:
            return CheckpointModule(
                id: self, title: "Target Size (Minimum)", principle: "Operable", level: "AA",
                symbol: "hand.tap.fill", colors: [.cyan, .mint, .blue],
                summary: "", scenarios: [], stageBuilder: { _, _, _ in AnyView(EmptyView()) }
            )
        }
    }

    static var availableModules: [CheckpointModule] {
        allCases.map(\.module).filter(\.isAvailable)
    }
}
