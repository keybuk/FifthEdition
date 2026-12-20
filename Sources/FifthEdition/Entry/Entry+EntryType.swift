//
//  Entry+EntryType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import RawRepresentableOptions

public extension Entry {
    /// Type of an entry object.
    @RawRepresentableOptions
    struct EntryType: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// Named section, rendered as a top-level heading.
        public static var section: Self

        /// Block of entries, with an optional heading.
        public static var entries: Self

        /// Homebrew modification marker.
        public static var homebrew: Self

        /// Quotation.
        public static var quote: Self

        /// Entries rendered inline, without separating paragraphs.
        public static var inline: Self

        /// Entries rendered inline, as a single block.
        public static var inlineBlock: Self

        /// Set of options from which some may be chosen.
        public static var options: Self

        /// Group of related tables.
        public static var tableGroup: Self

        /// Table.
        public static var table: Self

        /// Table row with styling.
        @Option("row") public static var tableRow: Self

        /// Table cell with roll or width information.
        @Option("cell") public static var tableCell: Self

        /// List of items.
        public static var list: Self

        /// Numeric bonus.
        public static var bonus: Self

        /// Numeric bonus to speed.
        public static var bonusSpeed: Self

        /// Dice roll.
        public static var dice: Self

        /// Ability save DC formula.
        public static var abilityDc: Self

        /// Ability attack modifier formula.
        public static var abilityAttackMod: Self

        /// Generic ability formula.
        public static var abilityGeneric: Self

        /// Hyperlink.
        public static var link: Self

        /// Optional feature with prerequisite text (deprecated).
        @Option("optfeature") public static var optFeature: Self

        /// Inset box.
        public static var inset: Self

        /// Inset box of text to be read aloud.
        public static var insetReadaloud: Self

        /// Variant rule.
        public static var variant: Self

        /// Variant rule, nested within another entry.
        public static var variantInner: Self

        /// Variant rule sub-heading.
        public static var variantSub: Self

        /// List item.
        public static var item: Self

        /// List sub-item.
        public static var itemSub: Self

        /// List item for a spell.
        public static var itemSpell: Self

        /// Image.
        public static var image: Self

        /// Gallery of images.
        public static var gallery: Self

        /// Named action.
        public static var actions: Self

        /// Attack.
        public static var attack: Self

        /// Inline statblock, with the data embedded.
        public static var statblockInline: Self

        /// Statblock, by reference.
        public static var statblock: Self

        /// Reference to a class feature.
        public static var refClassFeature: Self

        /// Reference to a subclass feature.
        public static var refSubclassFeature: Self

        /// Reference to an optional feature.
        @Option("refOptionalfeature") public static var refOptionalFeature: Self

        /// Reference to a feat.
        public static var refFeat: Self

        /// Horizontal rule.
        public static var hr: Self

        /// Spellcasting.
        public static var spellcasting: Self

        /// Flowchart.
        public static var flowchart: Self

        /// Flowchart block.
        public static var flowBlock: Self

        /// Recipe ingredient.
        public static var ingredient: Self

        /// Wrapper around other entries.
        public static var wrapper: Self
    }

    /// Type of the entry object, or `nil` for a string or integer.
    var type: EntryType? {
        switch self {
        case .integer, .string: nil
        case .section: .section
        case .entries: .entries
        case .homebrew: .homebrew
        case .quote: .quote
        case .inline: .inline
        case .inlineBlock: .inlineBlock
        case .options: .options
        case .tableGroup: .tableGroup
        case .table: .table
        case .tableRow: .tableRow
        case .tableCell: .tableCell
        case .list: .list
        case .bonus: .bonus
        case .bonusSpeed: .bonusSpeed
        case .dice: .dice
        case .abilityDc: .abilityDc
        case .abilityAttackMod: .abilityAttackMod
        case .abilityGeneric: .abilityGeneric
        case .link: .link
        case .optFeature: .optFeature
        case .inset: .inset
        case .insetReadaloud: .insetReadaloud
        case .variant: .variant
        case .variantInner: .variantInner
        case .variantSub: .variantSub
        case .item: .item
        case .itemSub: .itemSub
        case .itemSpell: .itemSpell
        case .image: .image
        case .gallery: .gallery
        case .actions: .actions
        case .attack: .attack
        case .statblockInline: .statblockInline
        case .statblock: .statblock
        case .refClassFeature: .refClassFeature
        case .refSubclassFeature: .refSubclassFeature
        case .refOptionalFeature: .refOptionalFeature
        case .refFeat: .refFeat
        case .hr: .hr
        case .spellcasting: .spellcasting
        case .flowchart: .flowchart
        case .flowBlock: .flowBlock
        case .ingredient: .ingredient
        case .wrapper: .wrapper
        }
    }
}
