//
//  Entry+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry: Changeable {
    /// Returns the value with a change made.
    ///
    /// A string entry is changed as a `String`, and an entry object passes the change on to the strings of the
    /// properties it reaches, however deeply they are nested. Strings that identify rather than describe, such as
    /// sources,
    /// identifiers, styles, paths and references, are left as they are, as are images and stat blocks.
    ///
    /// ```swift
    /// let bite = Entry.entries(.init(name: "Bite", entries: ["The wolf bites."]))
    /// try bite.applying(.replace(Replacement("wolf", replacement: "dog")))
    /// // .entries(.init(name: "Bite", entries: ["The dog bites."]))
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed entry.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        switch self {
        case let .string(string): try .string(string.applying(change))
        // TODO: Change the text of spellcasting entries, once they describe their own changes.
        case .integer, .bonus, .bonusSpeed, .dice, .abilityDc, .abilityAttackMod, .image, .gallery, .statblockInline,
             .statblock, .refClassFeature, .refSubclassFeature, .refOptionalFeature, .refFeat, .hr, .spellcasting:
            self
        case let .section(entries): try .section(entries.applying(change))
        case let .entries(entries): try .entries(entries.applying(change))
        case let .homebrew(homebrew): try .homebrew(homebrew.applying(change))
        case let .quote(quote): try .quote(quote.applying(change))
        case let .inline(entries): try .inline(entries.applying(change))
        case let .inlineBlock(entries): try .inlineBlock(entries.applying(change))
        case let .options(options): try .options(options.applying(change))
        case let .tableGroup(tableGroup): try .tableGroup(tableGroup.applying(change))
        case let .table(table): try .table(table.applying(change))
        case let .tableRow(row): try .tableRow(row.applying(change))
        case let .tableCell(cell): try .tableCell(cell.applying(change))
        case let .list(list): try .list(list.applying(change))
        case let .abilityGeneric(abilityGeneric): try .abilityGeneric(abilityGeneric.applying(change))
        case let .link(link): try .link(link.applying(change))
        case let .optFeature(optFeature): try .optFeature(optFeature.applying(change))
        case let .inset(entries): try .inset(entries.applying(change))
        case let .insetReadaloud(entries): try .insetReadaloud(entries.applying(change))
        case let .variant(entries): try .variant(entries.applying(change))
        case let .variantInner(entries): try .variantInner(entries.applying(change))
        case let .variantSub(entries): try .variantSub(entries.applying(change))
        case let .item(item): try .item(item.applying(change))
        case let .itemSub(item): try .itemSub(item.applying(change))
        case let .itemSpell(itemSpell): try .itemSpell(itemSpell.applying(change))
        case let .actions(entries): try .actions(entries.applying(change))
        case let .attack(attack): try .attack(attack.applying(change))
        case let .flowchart(flowchart): try .flowchart(flowchart.applying(change))
        case let .flowBlock(flowBlock): try .flowBlock(flowBlock.applying(change))
        case let .ingredient(ingredient): try .ingredient(ingredient.applying(change))
        case let .wrapper(wrapper): try .wrapper(wrapper.applying(change))
        }
    }
}

extension Entry: TextChangeable {}
