//
//  ContentView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 30/07/26.
//


import SwiftUI

// MARK: - Home

struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.dynamicTypeSize) private var typeSize

    private var columns: [GridItem] {
        let count: Int
        if typeSize.isAccessibilitySize {
            count = 1
        } else if horizontalSizeClass == .regular {
            // Even column count (4 when enough items exist, else 2) so cards never straddle the center hinge
            count = CheckpointID.availableModules.count >= 4 ? 4 : 2
        } else {
            count = 2
        }
        return Array(repeating: GridItem(.flexible(), spacing: 16), count: count)
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Explore broken vs. accessible patterns, one success criterion at a time.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(CheckpointID.availableModules) { module in
                            NavigationLink {
                                CheckpointDirectoryView(module: module)
                            } label: {
                                CheckpointTile(module: module)
                            }
                            .buttonStyle(TilePressStyle())
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemBackground))
            .navigationTitle("WCAG Checkpoints")
        }
    }
}

// MARK: - Tile

struct CheckpointTile: View {
    let module: CheckpointModule
    @Environment(\.colorSchemeContrast) private var contrast

    private let tileShape = RoundedRectangle(cornerRadius: 32, style: .continuous)

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                Image(systemName: module.symbol)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(
                        LinearGradient(colors: module.colors, startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 15, style: .continuous)
                    )
                Spacer()
                Text("Level \(module.level)")
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color(.tertiarySystemFill), in: Capsule())
            }

            Text(module.id.rawValue)
                .font(.title.bold().monospacedDigit())
            Text(module.title)
                .font(.headline)
                .multilineTextAlignment(.leading)
            Label("\(module.scenarioCount ?? 0) scenarios", systemImage: "square.stack.3d.up")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(.primary)
        .padding(18)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground), in: tileShape)
        .glassEffect(.clear.interactive(), in: tileShape)
        .overlay(
            tileShape
                .strokeBorder(
                    contrast == .increased ? Color.primary : Color.primary.opacity(0.08),
                    lineWidth: contrast == .increased ? 2 : 1
                )
        )
        .contentShape(tileShape)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(module.id.rawValue), \(module.title), Level \(module.level)")
        .accessibilityValue("\(module.scenarioCount ?? 0) scenarios")
        .accessibilityHint("Opens the scenario list")
        .accessibilityInputLabels([module.id.rawValue, module.title])
    }
}

struct TilePressStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed && !reduceMotion ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.85 : 1)
            .animation(reduceMotion ? nil : .spring(duration: 0.25), value: configuration.isPressed)
    }
}

#Preview {
    ContentView()
}


/*
struct Banner: Identifiable {
    let id = UUID()
    let image: String
    let title: String
    
}

struct ContentView: View {
    
    let banners: [Banner] = [
        Banner(image: "carplay", title: "carplay"),
        Banner(image: "catalyst", title: "catalyst"),
        Banner(image: "classkit", title: "classkit"),
        Banner(image: "cloudkit", title: "cloudkit")
    ]
    
    @State private var currentIndex: Int = 0
    
    private let timer = Timer.publish(
        every: 3,
        on: .main,
        in: .common
    ).autoconnect()
    
    var body: some View {
        TabView(selection: $currentIndex) {
            ForEach(banners.indices, id: \.self) { index in
                Image(banners[index].image)
                    .resizable()
                    .frame(width: 200, height: 200)
                    .padding()
                    .tag(index)
                    .accessibilityLabel(banners[index].title)
            }
        }
        .tabViewStyle(.page)
        .onReceive(timer) { _ in
            withAnimation(.easeInOut) {
                currentIndex = (currentIndex + 1) % banners.count
                
                UIAccessibility.post(notification: .announcement, argument: "\(banners[currentIndex].title)")
            }
            print(currentIndex)
        }
    }
}

 */
