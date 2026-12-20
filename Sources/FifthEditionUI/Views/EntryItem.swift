//
//  EntryItem.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying an item of a list.
///
/// The name of the item runs in to its first paragraph. An item has its name in bold, an item within another has it
/// in italics, and a spell item, such as a line of spells that can be cast at will, has it in plain text. A block of
/// entries can be displayed as an item, as it is in a set of options.
struct EntryItem: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Name of the item, which may contain inline markup.
    private let name: String?

    /// Entries of the item.
    private let entries: [Entry]

    /// Whether a period follows the name.
    private let addsPeriod: Bool

    /// Style of the name.
    private let nameStyle: NameStyle

    /// Creates a view displaying an item of a list.
    /// - Parameters:
    ///   - item: Item to display.
    ///   - isSub: Whether the item is within another item.
    init(_ item: Entry.Item, isSub: Bool = false) {
        name = item.name
        entries = (item.entry.map { [$0] } ?? []) + (item.entries ?? [])
        addsPeriod = item.nameDot ?? true
        nameStyle = isSub ? .italic : .bold
    }

    /// Creates a view displaying a block of entries as an item of a list.
    /// - Parameter block: Block to display.
    init(_ block: Entry.Entries) {
        name = block.name
        entries = block.entries
        addsPeriod = true
        nameStyle = .bold
    }

    /// Creates a view displaying a spell item of a list.
    /// - Parameter item: Item to display.
    init(_ item: Entry.ItemSpell) {
        name = item.name
        entries = [item.entry]
        addsPeriod = false
        nameStyle = .plain
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if let heading {
                // The name is joined to the first entry when that is text.
                if let first = entries.first, first.isText {
                    Text("\(heading) \(entry: first, style: markupStyle, locale: locale)", bundle: .module)

                    // Later paragraphs do not hang, so that they are not taken for another item.
                    if entries.count > 1 {
                        EntryView(Array(entries.dropFirst()))
                            .textRenderer(HangingIndentRenderer(indent: 0))
                    }
                } else {
                    heading

                    EntryView(entries)
                }
            } else {
                EntryView(entries)
            }
        }
    }

    /// Text of the name of the item, in its style.
    private var heading: Text? {
        name.map { name in
            let heading = Text(heading: name, addsPeriod: addsPeriod, style: markupStyle, locale: locale)

            return switch nameStyle {
            case .bold: heading.bold()
            case .italic: heading.italic()
            case .plain: heading
            }
        }
    }
}

private extension EntryItem {
    /// Style of the name of an item.
    enum NameStyle {
        /// Name in bold.
        case bold

        /// Name in italics.
        case italic

        /// Name in plain text.
        case plain
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading, spacing: 8) {
            EntryItem(Entry.Item(name: "Amphibious", entry: "The dragon can breathe air and water."))

            EntryItem(Entry.Item(name: "Legendary Resistance (3/Day).", entries: [
                "If the dragon fails a saving throw, it can choose to succeed instead.",
                "A second paragraph of the same item.",
            ]))

            EntryItem(Entry.Item(name: "Sub-item", entry: "Has its name in italics."), isSub: true)

            EntryItem(Entry.ItemSpell(name: "At will:", entry: "{@spell detect magic|XPHB}, {@spell mage hand|XPHB}"))

            EntryItem(Entry.Entries(name: "Archery", entries: ["A block of entries displayed as an item."]))

            EntryItem(Entry.Item(entry: "An item without a name has no heading."))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
