//
//  ContentView.swift
//  WCAGAtlas
//
//  Created by DQ_Akshay on 30/07/26.
//

import SwiftUI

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

// MARK: - Home

struct ContentView: View {
    private let columns = [GridItem(.adaptive(minimum: 160), spacing: 16)]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Explore broken vs. accessible patterns, one success criterion at a time.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)

                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(Checkpoint.all.filter(\.isAvailable)) { checkpoint in
                            NavigationLink {
                                destination(for: checkpoint)
                            } label: {
                                CheckpointTile(checkpoint: checkpoint)
                            }
                            .buttonStyle(TilePressStyle())
                        }
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("WCAG Checkpoints")
        }
    }

    @ViewBuilder
    private func destination(for checkpoint: Checkpoint) -> some View {
        switch checkpoint.id {
        case "4.1.2": WCAG412DirectoryView()
        default: EmptyView()
        }
    }
}

// MARK: - Tile

struct CheckpointTile: View {
    let checkpoint: Checkpoint
    @Environment(\.colorSchemeContrast) private var contrast

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            HStack(alignment: .top) {
                Image(systemName: checkpoint.symbol)
                    .font(.title2)
                    .foregroundStyle(.white)
                    .frame(width: 48, height: 48)
                    .background(
                        LinearGradient(colors: checkpoint.colors, startPoint: .topLeading, endPoint: .bottomTrailing),
                        in: RoundedRectangle(cornerRadius: 14, style: .continuous)
                    )
                Spacer()
                Text("Level \(checkpoint.level)")
                    .font(.caption.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(Color(.tertiarySystemFill), in: Capsule())
            }

            Text(checkpoint.id)
                .font(.title.bold().monospacedDigit())
            Text(checkpoint.title)
                .font(.headline)
                .multilineTextAlignment(.leading)
            Label("\(checkpoint.scenarioCount ?? 0) scenarios", systemImage: "square.stack.3d.up")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(.primary)
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Color(.secondarySystemGroupedBackground), in: RoundedRectangle(cornerRadius: 22, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .strokeBorder(contrast == .increased ? Color.primary : Color(.separator).opacity(0.4),
                              lineWidth: contrast == .increased ? 2 : 1)
        )
        .contentShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(checkpoint.id), \(checkpoint.title), Level \(checkpoint.level)")
        .accessibilityValue("\(checkpoint.scenarioCount ?? 0) scenarios")
        .accessibilityHint("Opens the scenario list")
        .accessibilityInputLabels([checkpoint.id, checkpoint.title])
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
