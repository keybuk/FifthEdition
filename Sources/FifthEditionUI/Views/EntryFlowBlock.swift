//
//  EntryFlowBlock.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying a block of a flowchart, as a box with a rule around it, and its heading and text centered.
struct EntryFlowBlock: View {
    /// Block to display.
    private let block: Entry.FlowBlock

    /// Creates a view displaying a block of a flowchart.
    /// - Parameter block: Block to display.
    init(_ block: Entry.FlowBlock) {
        self.block = block
    }

    var body: some View {
        EntryInset(.init(name: block.name, entries: block.entries, style: .centered), edges: .all)
    }
}

#Preview {
    ScrollView {
        EntryFlowBlock(.init(name: "Second Layer: Dis", entries: [
            "{@i For 10th to 13th-level characters}",
            .list(.init(items: [
                "The characters meet {@creature Dispater|MPMM}.",
                "An item that is long enough to need more than one line keeps its own alignment.",
            ])),
        ]))
    }
    .textSelection(.enabled)
    .tint(.legacyStatBlock)
    .frame(width: 400, height: 200)
    .padding()
}
