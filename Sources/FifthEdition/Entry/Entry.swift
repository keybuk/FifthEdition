//
//  Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

/// Descriptive text, or a structure made up of other entries.
///
/// Entries are the building blocks of all descriptive text. An entry is either plain text in a ``string(_:)``, an
/// ``integer(_:)``, or a structure such as a ``list(_:)`` or ``table(_:)``, whose associated value describes it and
/// usually holds further entries.
///
/// Most structures have a `name`, which is the heading of the entry. Both it and plain text may contain inline markup,
/// see <doc:Markup>.
public indirect enum Entry: Equatable, Hashable, Sendable {
    /// Plain text, which may contain inline markup, see <doc:Markup>.
    case string(String)

    /// Integer value.
    case integer(Int)

    /// Named section, rendered as a top-level heading.
    case section(Entries)

    /// Block of entries, with an optional heading.
    case entries(Entries)

    /// Homebrew modification marker.
    case homebrew(Homebrew)

    /// Quotation.
    case quote(Quote)

    /// Entries rendered inline, without separating paragraphs.
    case inline(Entries)

    /// Entries rendered inline, as a single block.
    case inlineBlock(Entries)

    /// Set of options from which some may be chosen.
    case options(Options)

    /// Group of related tables.
    case tableGroup(TableGroup)

    /// Table.
    case table(Table)

    /// Table row with styling.
    case tableRow(Table.Row)

    /// Table cell with roll or width information.
    case tableCell(Table.Cell)

    /// List of items.
    case list(List)

    /// Numeric bonus.
    case bonus(Bonus)

    /// Numeric bonus to speed.
    case bonusSpeed(Bonus)

    /// Dice roll.
    case dice(Dice)

    /// Ability save DC formula.
    case abilityDc(AbilityFormula)

    /// Ability attack modifier formula.
    case abilityAttackMod(AbilityFormula)

    /// Generic ability formula.
    case abilityGeneric(AbilityGeneric)

    /// Hyperlink.
    case link(Link)

    /// Optional feature with prerequisite text.
    case optFeature(OptFeature)

    /// Inset box.
    case inset(Entries)

    /// Inset box of text to be read aloud.
    case insetReadaloud(Entries)

    /// Variant rule.
    case variant(Entries)

    /// Variant rule, nested within another entry.
    case variantInner(Entries)

    /// Variant rule sub-heading.
    case variantSub(Entries)

    /// List item.
    case item(Item)

    /// List sub-item.
    case itemSub(Item)

    /// List item for a spell.
    case itemSpell(ItemSpell)

    /// Image.
    case image(Image)

    /// Gallery of images.
    case gallery(Gallery)

    /// Named action.
    case actions(Entries)

    /// Attack.
    case attack(Attack)

    /// Inline statblock, with its content embedded.
    case statblockInline(StatblockInline)

    /// Statblock, by reference.
    case statblock(Statblock)

    /// Reference to a class feature.
    case refClassFeature(RefClassFeature)

    /// Reference to a subclass feature.
    case refSubclassFeature(RefSubclassFeature)

    /// Reference to an optional feature.
    case refOptionalFeature(RefOptionalFeature)

    /// Reference to a feat.
    case refFeat(RefFeat)

    /// Horizontal rule.
    case hr

    /// Spellcasting.
    case spellcasting(Spellcasting)

    /// Flowchart.
    case flowchart(Flowchart)

    /// Flowchart block.
    case flowBlock(FlowBlock)

    /// Recipe ingredient.
    case ingredient(Ingredient)

    /// Wrapper around other entries.
    case wrapper(Wrapper)
}

extension Entry: ExpressibleByStringLiteral {
    /// Initialize ``string(_:)`` from a string literal.
    public init(stringLiteral value: String) {
        self = .string(value)
    }
}

extension Entry: ExpressibleByStringInterpolation {}

extension Entry: ExpressibleByIntegerLiteral {
    /// Initialize ``integer(_:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .integer(value)
    }
}
