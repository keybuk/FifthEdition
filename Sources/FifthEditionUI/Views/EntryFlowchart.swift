//
//  EntryFlowchart.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying a flowchart, as a column of blocks joined by lines.
///
/// The lines use the active ``tint(_:)`` color, as the blocks do.
struct EntryFlowchart: View {
    /// Flowchart to display.
    private let flowchart: Entry.Flowchart

    /// Creates a view displaying a flowchart.
    /// - Parameter flowchart: Flowchart to display.
    init(_ flowchart: Entry.Flowchart) {
        self.flowchart = flowchart
    }

    var body: some View {
        VStack(spacing: 0) {
            ForEach(flowchart.blocks.indices, id: \.self) { index in
                if index > flowchart.blocks.startIndex {
                    Rectangle()
                        .fill(.tint)
                        .frame(width: 2, height: 16)
                }

                EntryView(flowchart.blocks[index])
            }
        }
        .frame(maxWidth: .infinity)
    }
}

#Preview {
    ScrollView {
        EntryFlowchart(.init(blocks: [
            .flowBlock(.init(name: "Chapter 1: A Friend in Need", entries: [
                "Volo gives the adventurers a quest and an estate as their reward.",
            ])),
            .flowBlock(.init(name: "Chapter 2: Trollskull Alley", entries: [
                "Adventurers settle into their new estate and meet the neighbors.",
            ])),
            .flowBlock(.init(entries: ["A fireball explodes in Trollskull Alley, setting off an investigation."])),
        ]))
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .frame(width: 400, height: 400)
    .padding()
}
