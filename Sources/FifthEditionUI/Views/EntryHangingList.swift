//
//  EntryHangingList.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/18/26.
//

import FifthEdition
import SwiftUI

/// View displaying entries as the items of a hanging list.
///
/// Every line of an entry but the first is indented. A block of entries is displayed as an item, with its name run
/// in to its first paragraph, and other entries are displayed as they are in an ``EntryView``.
struct EntryHangingList: View {
    /// Entries to display.
    private let entries: [Entry]

    /// Creates a view displaying entries as the items of a hanging list.
    /// - Parameter entries: Entries to display.
    init(_ entries: [Entry]) {
        self.entries = entries
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(entries.indices, id: \.self) { index in
                item(for: entries[index])
                    .hangingIndent(EntryList.indent)
            }
        }
        // A stack within another can be offered less than its height when there is room for both, and truncates its
        // text.
        .fixedSize(horizontal: false, vertical: true)
    }

    /// Returns the view for an entry displayed as an item of the list.
    /// - Parameter entry: Entry to display.
    @ViewBuilder
    private func item(for entry: Entry) -> some View {
        switch entry {
        case let .entries(block), let .section(block):
            EntryItem(block)
        default:
            EntryView(entry)
        }
    }
}

#Preview {
    ScrollView {
        EntryHangingList([
            .entries(.init(name: "Pounce", entries: [
                .string("The dragon moves up to half its {@variantrule Speed|XPHB}, and it makes one Rend attack. "
                    + "A block that is long enough to need more than one line is indented beneath its name."),
            ])),
            .item(.init(name: "Detect", entry: "An item is displayed as it is in any list.")),
            "An entry without a name.",
        ])
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
