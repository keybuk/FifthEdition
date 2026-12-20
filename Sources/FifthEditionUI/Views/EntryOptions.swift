//
//  EntryOptions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a set of options.
///
/// The options are displayed in the order of their names, with those that have no name after the rest. Options with
/// the style of a list are displayed as the items of one, and otherwise as a block of entries.
struct EntryOptions: View {
    /// Options to display.
    private let options: Entry.Options

    /// Creates a view displaying a set of options.
    /// - Parameter options: Options to display.
    init(_ options: Entry.Options) {
        self.options = options
    }

    var body: some View {
        if options.style == .hangNoTitle {
            EntryHangingList(options.sortedEntries)
        } else {
            EntryBlock(.init(name: options.name, entries: options.sortedEntries))
        }
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryOptions(.init(style: .hangNoTitle, entries: [
                .entries(.init(name: "Protection", entries: ["You can impose {@b Disadvantage} on an attack."])),
                .entries(.init(name: "Archery", entries: ["You gain a +2 bonus to attack rolls."])),
            ]))

            EntryOptions(.init(name: "Fighting Style", entries: [
                .entries(.init(name: "Protection", entries: ["You can impose {@b Disadvantage} on an attack."])),
                .entries(.init(name: "Archery", entries: ["You gain a +2 bonus to attack rolls."])),
                "An option without a name comes after the rest.",
            ]))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
