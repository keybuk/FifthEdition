//
//  EntryList.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import FifthEdition
import SwiftUI

/// View displaying a list of entries.
///
/// The style of the list decides the marker before each item, and how the lines of an item are indented. A list
/// that is an item of another is displayed within it, without a marker of its own.
///
/// A list with columns has its items divided evenly between them, read down and then across. It has fewer columns, or
/// only one, where they would be too narrow to read.
struct EntryList: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Width of a few words, which a column of the list is never narrower than when its items need more.
    @ScaledMetric private var proseWidth: CGFloat = 240

    /// Indentation of the lines of an item.
    static let indent: CGFloat = 10

    /// Width of the number before an item.
    private static let numberWidth: CGFloat = 24

    /// Space between items.
    private static let spacing: CGFloat = 4

    /// List to display.
    private let list: Entry.List

    /// Creates a view displaying a list of entries.
    /// - Parameter list: List to display.
    init(_ list: Entry.List) {
        self.list = list
    }

    var body: some View {
        VStack(alignment: .leading, spacing: Self.spacing) {
            if let name = list.name {
                Text(markup: name, style: markupStyle, locale: locale)
                    .bold()
            }

            if let columns = list.columns, columns > 1 {
                EntryColumnsLayout(columnCount: columns, minimumWidth: proseWidth, spacing: Self.spacing) {
                    rows
                }
            } else {
                rows
            }
        }
        .bold(list.style == .name)
        // The text of an item stays beside its marker, even where the text around the list is centered.
        .multilineTextAlignment(.leading)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// Items of the list, each with its marker.
    private var rows: some View {
        ForEach(list.items.indices, id: \.self) { index in
            if case let .list(child) = list.items[index] {
                EntryList(child)
                    .padding(.leading, Self.indent)
            } else {
                row(for: list.items[index], at: index)
            }
        }
    }

    /// Marker before each item of the list.
    private var marker: Marker {
        if list.style == nil || list.style == .name {
            .bullet
        } else if list.style == .decimal {
            .decimal
        } else if list.style == .lowerRoman {
            .lowerRoman
        } else if list.style == .upperRoman {
            .upperRoman
        } else {
            .none
        }
    }

    /// Returns the view for an item of the list.
    /// - Parameters:
    ///   - item: Item to display.
    ///   - index: Index of the item in the list.
    @ViewBuilder
    private func row(for item: Entry, at index: Int) -> some View {
        if let markerText = marker.text(for: (list.start ?? 1) + index, locale: locale) {
            HStack(alignment: .firstTextBaseline) {
                // Markers are as wide as each other, so that the items line up.
                markerText
                    .monospacedDigit()
                    .frame(minWidth: marker == .bullet ? nil : Self.numberWidth, alignment: .trailing)
                EntryView(item)
            }
        } else if list.style == .hangNoTitle || list.style == .caption {
            // Every line of an item but the first is indented.
            EntryView(item)
                .hangingIndent(Self.indent)
        } else if list.style == .hang || list.style == .hangSubtrait {
            EntryView(item)
                .padding(.leading, Self.indent)
        } else {
            EntryView(item)
        }
    }
}

private extension EntryList {
    /// Marker before each item of a list.
    enum Marker {
        /// Bullet.
        case bullet

        /// Decimal number.
        case decimal

        /// Lowercase Roman numeral.
        case lowerRoman

        /// No marker.
        case none

        /// Uppercase Roman numeral.
        case upperRoman

        /// Returns the text of the marker before an item.
        /// - Parameters:
        ///   - number: Number of the item in the list.
        ///   - locale: Locale to format the number for.
        /// - Returns: `nil` if the list has no markers.
        func text(for number: Int, locale: Locale) -> Text? {
            switch self {
            case .bullet: Text(verbatim: "\u{2022}")
            case .decimal: Text(verbatim: number.formatted(.number.grouping(.never).locale(locale)) + ".")
            case .lowerRoman: Text(verbatim: number.romanNumeral.lowercased() + ".")
            case .upperRoman: Text(verbatim: number.romanNumeral + ".")
            case .none: nil
            }
        }
    }
}

#Preview {
    ScrollView {
        EntryView(
            .list(.init(items: [
                "A list without a style has a bullet before each item.",
                "An item that is long enough to need more than one line wraps beside its bullet, not beneath it.",
                .list(.init(items: ["A list within a list.", "It is indented."])),
            ])),
            .list(.init(items: ["Decimal numbers.", "From the start."], style: .decimal, start: 3)),
            .list(.init(items: ["Lowercase Roman numerals.", "Second.", "Third.", "Fourth."],
                        style: .lowerRoman)),
            .list(.init(items: ["Uppercase Roman numerals.", "Second."], style: .upperRoman)),
            .list(.init(name: "A Named List",
                        items: ["Without bullets.", "With less indentation."],
                        style: .noBullets)),
            .list(.init(items: [
                .item(.init(name: "Amphibious", entry: "The dragon can breathe air and water.")),
                .item(.init(name: "Legendary Resistance (3/Day).", entries: [
                    "If the dragon fails a saving throw, it can choose to succeed instead.",
                    "A second paragraph of the same item.",
                ])),
                .itemSub(.init(name: "Sub-item", entry: "Has its name in italics.")),
                .itemSpell(.init(name: "At will:", entry: "{@spell detect magic|XPHB}, {@spell mage hand|XPHB}")),
            ], style: .hangNoTitle)),
            .options(.init(style: .hangNoTitle, entries: [
                .entries(.init(name: "Protection", entries: ["You can impose {@b Disadvantage} on an attack."])),
                .entries(.init(name: "Archery", entries: ["You gain a +2 bonus to attack rolls."])),
            ])),
        )
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}

#Preview("Columns") {
    ScrollView {
        EntryView(
            .list(.init(items: [
                "{@spell acid splash|XPHB}",
                "{@spell chill touch|XPHB}",
                "{@spell fire bolt|XPHB}",
                "{@spell light|XPHB}",
                "{@spell mage hand|XPHB}",
                "{@spell minor illusion|XPHB}",
                "{@spell ray of frost|XPHB}",
            ], columns: 3)),
            .list(.init(items: [
                .item(.init(name: "Acrobatics", entry: "Stay on your feet in a tricky situation.")),
                .item(.init(name: "Arcana", entry: "Recall lore about spells, magic items, and the planes.")),
                .item(.init(name: "Deception", entry: "Tell a convincing lie.")),
                .item(.init(name: "Stealth", entry: "Escape notice by moving quietly and hiding behind things.")),
            ], style: .hangNoTitle, columns: 2)),
        )
        .frame(maxWidth: .infinity, alignment: .leading)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 480, height: 300)
    .padding()
}
