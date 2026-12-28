//
//  Entry+IndexPath.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import Foundation

public extension Entry {
    /// Entries of a section or block, each of which can be displayed separately from the others.
    ///
    /// This is empty for any other kind of entry, such as a list or an inset, and for a block that has a style, since
    /// those are displayed as a whole.
    var blockEntries: [Entry] {
        switch self {
        case let .section(block) where block.style == nil, let .entries(block) where block.style == nil: block.entries
        default: []
        }
    }

    /// Returns the index path of the entry with an identifier, as references to an area and the regions of a map have.
    ///
    /// ```swift
    /// chapter.indexPath(ofEntryWithID: "0a7")
    /// ```
    ///
    /// The index path is found in the same way as that of ``indexPath(ofSection:index:)``.
    ///
    /// - Parameter id: Identifier of the entry.
    /// - Returns: `nil` if no entry within this one, nor this one itself, has the identifier.
    func indexPath(ofEntryWithID id: String) -> IndexPath? {
        indexPaths { $0.id == id }.first
    }

    /// Returns the index path of the entry with a heading, as references to a book or adventure and its table of
    /// contents have.
    ///
    /// Each index is that of an entry in the ``blockEntries`` of the one before, beginning with this one, for which the
    /// index path is empty:
    /// ```swift
    /// let chapter: Entry = .section(.init(name: "The Cellar", entries: [
    ///     "It is dark.",
    ///     .entries(.init(name: "Treasure", entries: ["There is none."])),
    /// ]))
    ///
    /// chapter.indexPath(ofSection: "Treasure")
    /// // [1]
    /// ```
    ///
    /// The heading may be that of anything with one, such as an inset, the caption of a table, or the title of an
    /// image. The index path of something within an entry that is displayed as a whole, such as an item of a list, is
    /// that of the whole. A block without a heading has the index path of the first of its entries, which is where it
    /// begins.
    ///
    /// A stat block also has a heading, but not one that is counted with the others. It is found only when nothing else
    /// has the heading.
    ///
    /// - Parameters:
    ///   - heading: Heading to find, ignoring case and markup.
    ///   - index: Which of the entries with the same heading to find, where the first is zero.
    /// - Returns: `nil` if there are not enough entries with the heading.
    func indexPath(ofSection heading: String, index: Int = 0) -> IndexPath? {
        let heading = heading.normalizedHeading
        let headings = indexPaths { $0.heading?.normalizedHeading == heading }
        let indexPaths = if headings.isEmpty {
            indexPaths { $0.statblockHeading?.normalizedHeading == heading }
        } else {
            headings
        }
        return indexPaths.indices.contains(index) ? indexPaths[index] : nil
    }
}

private extension Entry {
    /// Entries directly within this one, in the order that they are displayed.
    var children: [Entry] {
        switch self {
        case let .actions(block), let .entries(block), let .inline(block), let .inlineBlock(block), let .inset(block),
             let .insetReadaloud(block), let .section(block), let .variant(block), let .variantInner(block),
             let .variantSub(block):
            block.entries
        case let .attack(attack): attack.attackEntries + attack.hitEntries
        case let .flowBlock(block): block.entries
        case let .flowchart(flowchart): flowchart.blocks
        case let .gallery(gallery): gallery.images.map(Entry.image)
        case let .homebrew(homebrew): homebrew.entries
        case let .ingredient(ingredient): [ingredient.entry]
        case let .item(item), let .itemSub(item): (item.entry.map { [$0] } ?? []) + item.entries
        case let .itemSpell(item): [item.entry]
        case let .list(list): list.items
        case let .optFeature(feature): feature.entries
        case let .options(options): options.sortedEntries
        case let .quote(quote): quote.entries
        case let .spellcasting(spellcasting): spellcasting.headerEntries + spellcasting.footerEntries
        case let .table(table): table.intro + table.rows.flatMap(\.entries) + table.footnotes + table.outro
        case let .tableCell(cell): cell.entry.map { [$0] } ?? []
        case let .tableGroup(group): group.tables.map(Entry.table)
        case let .tableRow(row): row.row
        case let .wrapper(wrapper): (wrapper.wrapped.map { [$0] } ?? []) + wrapper.wrappeds
        case .abilityAttackMod, .abilityDc, .abilityGeneric, .bonus, .bonusSpeed, .dice, .hr, .image, .integer, .link,
             .refClassFeature, .refFeat, .refOptionalFeature, .refSubclassFeature, .statblock, .statblockInline,
             .string:
            []
        }
    }

    /// Heading that a reference can have, or `nil` when the entry has none.
    var heading: String? {
        switch self {
        case let .actions(block), let .entries(block), let .inset(block), let .insetReadaloud(block),
             let .section(block), let .variant(block), let .variantInner(block):
            block.name
        case let .flowBlock(block): block.name
        case let .image(image): image.title
        case let .item(item), let .itemSub(item): item.name
        case let .itemSpell(item): item.name
        case let .optFeature(feature): feature.name
        case let .options(options): options.name
        case let .table(table): table.caption
        default: nil
        }
    }

    /// Identifier of the entry, or `nil` when it has none.
    var id: String? {
        switch self {
        case let .spellcasting(spellcasting): spellcasting.id
        case let .actions(value), let .entries(value), let .inline(value), let .inlineBlock(value),
             let .inset(value), let .insetReadaloud(value), let .section(value), let .variant(value),
             let .variantInner(value), let .variantSub(value):
            value.id
        case let .abilityAttackMod(value), let .abilityDc(value): value.id
        case let .abilityGeneric(value): value.id
        case let .attack(value): value.id
        case let .bonus(value), let .bonusSpeed(value): value.id
        case let .dice(value): value.id
        case let .flowBlock(value): value.id
        case let .flowchart(value): value.id
        case let .gallery(value): value.id
        case let .homebrew(value): value.id
        case let .image(value): value.id
        case let .ingredient(value): value.id
        case let .item(value), let .itemSub(value): value.id
        case let .itemSpell(value): value.id
        case let .link(value): value.id
        case let .list(value): value.id
        case let .optFeature(value): value.id
        case let .options(value): value.id
        case let .quote(value): value.id
        case let .statblock(value): value.id
        case let .table(value): value.id
        case let .tableCell(value): value.id
        case let .tableGroup(value): value.id
        case let .tableRow(value): value.id
        case let .wrapper(value): value.id
        case .hr, .integer, .refClassFeature, .refFeat, .refOptionalFeature, .refSubclassFeature, .statblockInline,
             .string:
            nil
        }
    }

    /// Heading of the entry when it is a stat block, and otherwise `nil`.
    var statblockHeading: String? {
        switch self {
        case let .statblock(statblock): statblock.name
        case let .statblockInline(statblock): statblock.statblock.content.name
        default: nil
        }
    }

    /// Index path of where the display of the entry begins, relative to the entry.
    ///
    /// This is the entry itself, except for a block without a heading, which begins with the first of its entries.
    var start: IndexPath {
        guard heading == nil, let first = blockEntries.first else { return [] }

        return [0] + first.start
    }

    /// Returns the index paths of the entries that match a condition, in the order that they are displayed.
    /// - Parameter isMatch: Closure that returns whether an entry matches.
    func indexPaths(where isMatch: (Entry) -> Bool) -> [IndexPath] {
        let own = isMatch(self) ? [start] : []
        let blockEntries = blockEntries
        if blockEntries.isEmpty {
            // The whole entry is displayed together, so whatever is within it has its index path.
            return own + children.flatMap { $0.indexPaths(where: isMatch).map { _ in [] } }
        }

        return own + blockEntries.enumerated().flatMap { index, entry in
            entry.indexPaths(where: isMatch).map { [index] + $0 }
        }
    }
}

private extension Entry.Table.RowItem {
    /// Entries of the cells in the row.
    var entries: [Entry] {
        switch self {
        case let .cells(cells): cells
        case let .row(row): row.row
        }
    }
}

private extension String {
    /// Heading without its markup or surrounding space, and in lowercase, to compare with another.
    var normalizedHeading: String {
        formatted(.markup).lowercased().trimmingCharacters(in: .whitespacesAndNewlines)
    }
}
