//
//  SourceFilter.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import SwiftUI

/// View that chooses the sources whose content is listed.
struct SourceFilter: View {
    /// Identifiers of the sources whose content isn't listed.
    @Binding private var hiddenSources: Set<String>

    /// Sources to choose from.
    private let sources: [Source]

    /// Creates a view that chooses the sources whose content is listed.
    /// - Parameters:
    ///   - sources: Sources to choose from.
    ///   - hiddenSources: Identifiers of the sources whose content isn't listed.
    init(sources: [Source], hiddenSources: Binding<Set<String>>) {
        self.sources = sources
        _hiddenSources = hiddenSources
    }

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Button("Select All") {
                    hiddenSources = []
                }
                .disabled(hiddenSources.isEmpty)

                Spacer()

                Button("Hide All") {
                    hiddenSources = Set(sources.map(\.id))
                }
                .disabled(sources.allSatisfy { hiddenSources.contains($0.id) })
            }
            .padding()

            Divider()

            List(sources) { source in
                Toggle(isOn: isShown(source)) {
                    Text(verbatim: source.name)
                    if let published = source.published {
                        Text(published, format: Date.FormatStyle(date: .abbreviated))
                    }
                }
            }
        }
    }

    /// Returns whether the content of a source is listed.
    /// - Parameter source: Source of the content.
    /// - Returns: Binding that lists or hides the content.
    private func isShown(_ source: Source) -> Binding<Bool> {
        Binding {
            !hiddenSources.contains(source.id)
        } set: { isShown in
            if isShown {
                hiddenSources.remove(source.id)
            } else {
                hiddenSources.insert(source.id)
            }
        }
    }
}

#Preview {
    @Previewable @State var hiddenSources: Set = ["MM"]

    SourceFilter(sources: [
        Source(id: "MM", name: "Monster Manual (2014)", published: Date(timeIntervalSince1970: 1_412_035_200)),
        Source(id: "XMM", name: "Monster Manual (2024)", published: Date(timeIntervalSince1970: 1_739_836_800)),
        Source(id: "ESK", name: "ESK", published: nil),
    ], hiddenSources: $hiddenSources)
        .frame(width: 320, height: 480)
}
