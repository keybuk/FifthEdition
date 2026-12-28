//
//  EntryStatblock.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying the statblock of content that an entry refers to.
///
/// The content is displayed by the view that ``SwiftUICore/View/entryStatblock(content:)`` provides, in a frame unless
/// it is descriptive text or has the `inset` style. Without one the name of the statblock is displayed, as a link to
/// the content.
struct EntryStatblock: View {
    /// Provider of the view displaying the content.
    @Environment(\.entryStatblock) private var entryStatblock

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Statblock to display.
    private let statblock: Entry.Statblock

    /// Creates a view displaying a statblock.
    /// - Parameter statblock: Statblock to display.
    init(_ statblock: Entry.Statblock) {
        self.statblock = statblock
    }

    var body: some View {
        if let entryStatblock {
            StatblockFrame(
                statblock.formatted(.statblock.locale(locale)),
                style: statblock.style,
                isCollapsible: statblock.collapsed == true,
                hasBorder: statblock.style != .inset && statblock.entity?.isFluff != true,
            ) {
                entryStatblock(statblock)
            }
        } else {
            Text("\(statblock, style: markupStyle, locale: locale)", bundle: .module)
        }
    }
}

#Preview("Statblocks") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryStatblock(.init(name: "Goblin", source: "MM", tag: .creature))

            EntryStatblock(.init(name: "Goblin", source: "MM", prop: .creatureFluff))

            EntryStatblock(.init(name: "Longsword", source: "PHB", tag: .item, style: .narrow))

            EntryStatblock(.init(name: "Knight", source: "MM", tag: .creature, style: .inset))
        }
    }
    .entryStatblock { statblock in
        VStack(alignment: .leading) {
            Text(verbatim: statblock.name ?? "")
                .font(.title)
            Text(verbatim: "The rest of the statblock is left to the imagination of the reader.")
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 600, height: 500)
    .padding()
}

#Preview("Collapsed") {
    ScrollView {
        EntryStatblock(.init(
            name: "Potions of Mana",
            source: "XYZ",
            tag: .item,
            displayName: "Potion of Mana",
            collapsed: true,
        ))
    }
    .entryStatblock { _ in
        Text(verbatim: "Restores an amount of mana, for those who have any.")
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 200)
    .padding()
}

#Preview("Without Content") {
    @Previewable @State var opened: MarkupReference?

    VStack(alignment: .leading, spacing: 16) {
        EntryStatblock(.init(name: "Goblin", source: "MM", tag: .creature))

        EntryStatblock(.init(name: "Goblin", source: "MM", prop: .creatureFluff))
    }
    .tint(.statBlock)
    .padding()
    .onOpenReference { opened = $0 }
    .popover(item: $opened) { reference in
        Text(verbatim: String(describing: reference))
            .padding()
    }
}
