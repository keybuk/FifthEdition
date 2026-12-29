//
//  Entry+Children.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry {
    /// Entries directly within this one, in the order that they are displayed.
    ///
    /// These are of every kind that the entry holds: the cells of a table come between its introduction and its
    /// footnotes, and the images of a gallery are each an ``image(_:)``. This is empty for an entry that holds none,
    /// such as text.
    ///
    /// The content of a stat block isn't included, even when it's embedded, as in ``statblockInline(_:)``.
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

    /// This entry, followed by every entry within it however deep, in the order that they are displayed.
    ///
    /// Each entry comes before its ``children``. This finds all of the entries of a kind in the text of a book or
    /// adventure, such as its maps, including those in a gallery:
    /// ```swift
    /// let maps = adventure.entries.flatMap(\.flattened).compactMap { entry -> Entry.Image? in
    ///     guard case let .image(image) = entry, image.imageType == .map else { return nil }
    ///     return image
    /// }
    /// ```
    var flattened: [Entry] {
        [self] + children.flatMap(\.flattened)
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
