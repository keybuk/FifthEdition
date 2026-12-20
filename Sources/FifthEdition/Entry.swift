//
//  Entry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation
import MemberwiseInit
import RawRepresentableOptions

/// A recursively renderable object.
///
/// Entries are the building blocks of all descriptive text in 5etools data. An entry is either a plain string (which
/// may contain `{@tag ...}` markup), an integer, or an object whose `type` determines its structure.
///
/// The `name` of an entry object is its heading, and may also contain inline markup, see <doc:Markup>.
public indirect enum Entry: Equatable, Hashable, Sendable {
    /// Plain text, which may contain inline `{@tag ...}` markup, see <doc:Markup>.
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

    /// Optional feature with prerequisite text (deprecated).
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

    /// Inline statblock, with the data embedded.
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

extension Entry {
    /// Properties common to most entry objects.
    protocol Common {
        /// Name, or heading, of the entry, which may contain inline markup.
        var name: String? { get set }

        /// Source the entry is from.
        var source: String? { get set }

        /// Page within the source.
        var page: Page? { get set }

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        var inSrd: Reference? { get set }

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        var inSrd52: Reference? { get set }

        /// Whether the entry is in the 2014 Basic Rules.
        var inBasicRules: Bool? { get set }

        /// Whether the entry is in the 2024 Basic Rules.
        var inBasicRules2024: Bool? { get set }

        /// Identifier of the entry.
        var id: String? { get set }
    }
}

public extension Entry {
    /// Entries with an optional heading.
    ///
    /// Used for `section`, `entries`, `inline`, `inlineBlock`, `inset`, `insetReadaloud`, `variant`, `variantInner`,
    /// `variantSub`, and `actions` entries.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Entries: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Child entries.
        public var entries: [Entry]

        /// Alternative names for the heading.
        public var alias: [String] = []

        /// Rendering style.
        public var style: String?
    }
}

extension Entry.Entries: Entry.Common {}

public extension Entry {
    /// Homebrew modification marker, showing new and replaced content.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Homebrew: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// New entries added by the homebrew.
        public var entries: [Entry] = []

        /// Entry to which the content was moved.
        public var movedTo: Entry?

        /// Original entries replaced by the homebrew.
        public var oldEntries: [Entry] = []
    }
}

extension Entry.Homebrew: Entry.Common {}

public extension Entry {
    /// Quotation.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Quote: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Quoted text.
        public var entries: [Entry]

        /// People to whom the quote is attributed.
        ///
        /// Each may contain inline markup, see <doc:Markup>.
        public var by: [String] = []

        /// Work the quote is taken from.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var from: String?

        /// Whether the automatically-inserted quotation marks should be skipped.
        public var skipMarks: Bool?

        /// Whether the quote should not be rendered in italics.
        public var skipItalics: Bool?

        /// Rendering style.
        public var style: String?
    }
}

extension Entry.Quote: Entry.Common {}

public extension Entry {
    /// Set of options from which some may be chosen.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Options: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Number of options that may be chosen as permanent features; `nil` for transient choices.
        public var count: Int?

        /// Style of the options, which are rendered as a list when it is ``List/Style/hangNoTitle``.
        public var style: List.Style?

        /// Options to choose from.
        public var entries: [Entry]
    }
}

extension Entry.Options: Entry.Common {}

public extension Entry.Options {
    /// Options in the order that they are displayed.
    ///
    /// Options are in the order of their names, with those that have no name after the rest. Options that have the
    /// same name, or no name, stay in the order of ``entries``.
    var sortedEntries: [Entry] {
        entries.enumerated()
            .sorted { lhs, rhs in
                switch (lhs.element.optionName, rhs.element.optionName) {
                case let (lhsName?, rhsName?) where lhsName != rhsName: lhsName < rhsName
                case (_?, nil): true
                case (nil, _?): false
                default: lhs.offset < rhs.offset
                }
            }
            .map(\.element)
    }
}

private extension Entry {
    /// Name that the entry is ordered by as an option.
    var optionName: String? {
        switch self {
        case let .entries(block), let .section(block): block.name
        case let .item(item), let .itemSub(item): item.name
        default: nil
        }
    }
}

public extension Entry {
    /// Table.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Table: Equatable, Hashable, Sendable {
        /// Column label: either a plain string or a header cell.
        ///
        /// The plain string may contain inline markup, see <doc:Markup>.
        public enum Label: Equatable, Hashable, Sendable {
            /// Plain text label.
            case string(String)

            /// Header cell with its own width and style.
            case header(HeaderCell)
        }

        /// Table row: either a plain array of cells or a styled row.
        public enum RowItem: Equatable, Hashable, Sendable {
            /// Plain row of cells.
            case cells([Entry])

            /// Row with its own style.
            case row(Row)
        }

        /// Table row with styling.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Row: Equatable, Hashable, Sendable {
            /// Name, or heading, of the entry, which may contain inline markup.
            public var name: String?

            /// Source the entry is from.
            public var source: String?

            /// Page within the source.
            public var page: Page?

            /// Whether, or under which name, the entry is in the 5.1 SRD.
            public var inSrd: Reference?

            /// Whether, or under which name, the entry is in the 5.2 SRD.
            public var inSrd52: Reference?

            /// Whether the entry is in the 2014 Basic Rules.
            public var inBasicRules: Bool?

            /// Whether the entry is in the 2024 Basic Rules.
            public var inBasicRules2024: Bool?

            /// Identifier of the entry.
            public var id: String?

            /// Rendering style.
            public var style: String?

            /// Cells of the row.
            public var row: [Entry]
        }

        /// Column header cell.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct HeaderCell: Equatable, Hashable, Sendable {
            /// Name, or heading, of the entry, which may contain inline markup.
            public var name: String?

            /// Source the entry is from.
            public var source: String?

            /// Page within the source.
            public var page: Page?

            /// Whether, or under which name, the entry is in the 5.1 SRD.
            public var inSrd: Reference?

            /// Whether, or under which name, the entry is in the 5.2 SRD.
            public var inSrd52: Reference?

            /// Whether the entry is in the 2014 Basic Rules.
            public var inBasicRules: Bool?

            /// Whether the entry is in the 2024 Basic Rules.
            public var inBasicRules2024: Bool?

            /// Identifier of the entry.
            public var id: String?

            /// Header text, which may contain inline markup, see <doc:Markup>.
            public var entry: String

            /// Number of columns spanned by the header.
            public var width: Int?

            /// Rendering style.
            public var style: String?
        }

        /// Table cell with roll or width information.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Cell: Equatable, Hashable, Sendable {
            /// Dice roll result matched by a cell.
            public enum Roll: Equatable, Hashable, Sendable {
                /// Cell matches any roll from `min` to `max` inclusive; `pad` is `true` when the numbers are
                /// zero-padded to two digits, e.g. `01–05`.
                case range(min: Int, max: Int, pad: Bool? = nil)

                /// Cell matches a single roll; `pad` is `true` when the number is zero-padded to two digits, e.g. `07`.
                case exact(Int, pad: Bool? = nil)
            }

            /// Name, or heading, of the entry, which may contain inline markup.
            public var name: String?

            /// Source the entry is from.
            public var source: String?

            /// Page within the source.
            public var page: Page?

            /// Whether, or under which name, the entry is in the 5.1 SRD.
            public var inSrd: Reference?

            /// Whether, or under which name, the entry is in the 5.2 SRD.
            public var inSrd52: Reference?

            /// Whether the entry is in the 2014 Basic Rules.
            public var inBasicRules: Bool?

            /// Whether the entry is in the 2024 Basic Rules.
            public var inBasicRules2024: Bool?

            /// Identifier of the entry.
            public var id: String?

            /// Cell content.
            public var entry: Entry?

            /// Number of columns spanned by the cell.
            public var width: Int?

            /// Dice roll result matched by the cell.
            public var roll: Roll?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Caption shown above the table.
        public var caption: String?

        /// Entries shown before the table (homebrew).
        public var intro: [Entry] = []

        /// Entries shown after the table (homebrew).
        public var outro: [Entry] = []

        /// Whether alternate rows are striped.
        public var isStriped: Bool?

        /// Whether a rolled result constructs a name from multiple columns.
        public var isNameGenerator: Bool?

        /// Rendering style.
        public var style: String?

        /// Column labels.
        public var colLabels: [Label] = []

        /// Multiple rows of column labels.
        public var colLabelRows: [[Label]] = []

        /// Column styles.
        public var colStyles: [String] = []

        /// Row labels.
        public var rowLabels: [String] = []

        /// Row styles.
        public var rowStyles: [String] = []

        /// Rows of the table.
        public var rows: [RowItem]

        /// Footnotes shown below the table.
        public var footnotes: [Entry] = []
    }
}

extension Entry.Table: Entry.Common {}
extension Entry.Table.Row: Entry.Common {}
extension Entry.Table.HeaderCell: Entry.Common {}
extension Entry.Table.Cell: Entry.Common {}

public extension Entry {
    /// Group of related tables.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct TableGroup: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Tables in the group.
        public var tables: [Table]
    }
}

extension Entry.TableGroup: Entry.Common {}

public extension Entry {
    /// List of items.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct List: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Items in the list.
        public var items: [Entry]

        /// Style of the list.
        public var style: Style?

        /// Number of columns to split the list into.
        public var columns: Int?

        /// Starting number for numbered lists.
        public var start: Int?
    }
}

extension Entry.List: Entry.Common {}

public extension Entry.List {
    /// Style of a list.
    ///
    /// Without a style, a list has a bullet before each item.
    @RawRepresentableOptions
    struct Style: CaseIterable, Codable, Equatable, Hashable, Sendable {
        /// List without bullets beneath its name as a caption, indenting all lines of an item but the first.
        @Option("list-caption") public static var caption: Self

        /// List numbered with decimal numbers.
        @Option("list-decimal") public static var decimal: Self

        /// List without bullets, indenting all lines of an item.
        @Option("list-hang") public static var hang: Self

        /// List without bullets, indenting all lines of an item but the first.
        @Option("list-hang-notitle") public static var hangNoTitle: Self

        /// List of the parts of a trait without bullets, indenting the first line of an item.
        @Option("list-hang-subtrait") public static var hangSubtrait: Self

        /// List numbered with lowercase Roman numerals.
        @Option("list-lower-roman") public static var lowerRoman: Self

        /// List with bullets, and all text in bold.
        @Option("list-name") public static var name: Self

        /// List without bullets, and less indentation.
        @Option("list-no-bullets") public static var noBullets: Self

        /// List numbered with uppercase Roman numerals.
        @Option("list-upper-roman") public static var upperRoman: Self
    }
}

public extension Entry {
    /// Numeric bonus, used for `bonus` and `bonusSpeed` entries.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Bonus: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Bonus value.
        public var value: Int
    }
}

extension Entry.Bonus: Entry.Common {}

public extension Entry {
    /// Dice roll.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Dice: Equatable, Hashable, Sendable {
        /// Dice to roll.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Roll: Codable, Equatable, Hashable, Sendable {
            /// Number of dice.
            public var number: Int

            /// Number of faces on each die.
            public var faces: Int

            /// Modifier added to the roll (unused).
            public var modifier: Int?

            /// Whether the modifier is hidden (unused).
            public var hideModifier: Bool?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Dice to roll.
        public var toRoll: [Roll] = []

        /// Whether the dice can be rolled.
        public var rollable: Bool?
    }
}

extension Entry.Dice: Entry.Common {}

public extension Entry {
    /// Ability-based formula, used for `abilityDc` and `abilityAttackMod` entries.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityFormula: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Ability abbreviations (`str`, `dex`, etc.) or `spellcasting`.
        public var attributes: [String]
    }
}

extension Entry.AbilityFormula: Entry.Common {}

public extension Entry {
    /// Generic ability formula.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct AbilityGeneric: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Formula text, which may contain inline markup, see <doc:Markup>.
        public var entry: String

        /// Ability abbreviations (`str`, `dex`, etc.) used in the formula.
        public var attributes: [String] = []
    }
}

extension Entry.AbilityGeneric: Entry.Common {}

public extension Entry {
    /// Hyperlink.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Link: Equatable, Hashable, Sendable {
        /// Link target.
        public enum Href: Equatable, Hashable, Sendable {
            /// Link to a page within 5etools.
            case `internal`(Internal)

            /// External URL.
            case external(URL)
        }

        /// Link to a page within 5etools.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Internal: Equatable, Hashable, Sendable {
            /// Additional key-value pair appended to the hash.
            @MemberwiseInit(.public, optionalsDefaultNil: true)
            public struct Subhash: Equatable, Hashable, Sendable {
                /// Subhash key.
                public var key: String

                /// Subhash values.
                public var values: [String]

                /// Whether the values are already URL-encoded.
                public var preEncoded: Bool?
            }

            /// Hover information for the link.
            @MemberwiseInit(.public, optionalsDefaultNil: true)
            public struct Hover: Codable, Equatable, Hashable, Sendable {
                /// Page of the hover target.
                public var page: Page

                /// Source of the hover target.
                public var source: String

                /// Hash overriding the link's hash for hover handlers.
                public var hash: String?

                /// Whether the hash is already URL-encoded.
                public var hashPreEncoded: Bool?
            }

            /// Path of the page.
            public var path: String

            /// Hash within the page.
            public var hash: String?

            /// Whether the hash is already URL-encoded.
            public var hashPreEncoded: Bool?

            /// Additional key-value pairs appended to the hash.
            public var subhashes: [Subhash] = []

            /// Hover information for the link.
            public var hover: Hover?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Link text, which may contain inline markup, see <doc:Markup>.
        public var entry: String

        /// Link target.
        public var href: Href
    }
}

extension Entry.Link: Entry.Common {}

public extension Entry {
    /// Optional feature with prerequisite text (deprecated).
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct OptFeature: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Prerequisite text, which may contain inline markup, see <doc:Markup>.
        public var prerequisite: String?

        /// Description of the feature.
        public var entries: [Entry] = []
    }
}

extension Entry.OptFeature: Entry.Common {}

public extension Entry {
    /// List item, used for `item` and `itemSub` entries.
    ///
    /// Exactly one of ``entry`` or ``entries`` should be present.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Item: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Single item content.
        public var entry: Entry?

        /// Multiple item contents.
        public var entries: [Entry] = []

        /// Rendering style.
        public var style: String?

        /// Whether a period follows the name; `false` omits it.
        public var nameDot: Bool?
    }
}

extension Entry.Item: Entry.Common {}

public extension Entry {
    /// List item for a spell.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct ItemSpell: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Item content.
        public var entry: Entry
    }
}

extension Entry.ItemSpell: Entry.Common {}

public extension Entry {
    /// Image.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Image: Equatable, Hashable, Sendable {
        /// Kind of image.
        public enum ImageType: String, Codable, Sendable {
            /// Map intended for the Dungeon Master.
            case map

            /// Map intended to be shown to players.
            case mapPlayer
        }

        /// Map grid.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Grid: Codable, Equatable, Hashable, Sendable {
            /// Kind of grid.
            public enum GridType: String, Codable, Sendable {
                /// Map has no grid.
                case gridless = "none"

                /// Grid of squares.
                case square

                /// Grid of hexagons in rows, with odd rows shifted.
                case hexRowsOdd

                /// Grid of hexagons in rows, with even rows shifted.
                case hexRowsEven

                /// Grid of hexagons in columns, with odd columns shifted.
                case hexColsOdd

                /// Grid of hexagons in columns, with even columns shifted.
                case hexColsEven
            }

            /// Kind of grid.
            public var type: GridType?

            /// Size of a single grid square or hex, in pixels.
            public var size: Int?

            /// Horizontal offset of the grid, in pixels.
            public var offsetX: Int?

            /// Vertical offset of the grid, in pixels.
            public var offsetY: Int?

            /// Map image scaling.
            public var scale: Double?

            /// Unit of measurement for the grid, such as `feet`.
            public var units: String?

            /// Number of units per grid square or hex.
            public var distance: Double?
        }

        /// Labelled region of a map.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct MapRegion: Equatable, Hashable, Sendable {
            /// Identifier of the area entry for the region.
            public var area: String?

            /// Polygon points bounding the region.
            public var points: [[Int]] = []
        }

        /// Position of a map within a parent map.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct MapParent: Codable, Equatable, Hashable, Sendable {
            /// Identifier of the parent map.
            public var id: String?

            /// Horizontal position within the parent map.
            public var offsetX: Int?

            /// Vertical position within the parent map.
            public var offsetY: Int?

            /// Horizontal scaling to match the parent map.
            public var scaleX: Double?

            /// Vertical scaling to match the parent map.
            public var scaleY: Double?

            /// Whether scaling is derived from the size ratio of the two maps.
            public var autoScale: Bool?
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Link to the image.
        public var href: MediaHref

        /// Link to a thumbnail of the image.
        public var hrefThumbnail: MediaHref?

        /// Title of the image, which may contain inline markup, see <doc:Markup>.
        public var title: String?

        /// Credit for the image, which may contain inline markup, see <doc:Markup>.
        public var credit: String?

        /// Alternative text for accessibility.
        ///
        /// May contain inline markup, see <doc:Markup>, which should be removed before use.
        public var altText: String?

        /// Kind of image.
        public var imageType: ImageType?

        /// Map grid.
        public var grid: Grid?

        /// Labelled regions of a map.
        public var mapRegions: [MapRegion] = []

        /// Whether map regions should be labelled.
        public var labelMapRegions: Bool?

        /// Position of the map within a parent map.
        public var mapParent: MapParent?

        /// Name of the map.
        public var mapName: String?

        /// Actual width of the image, in pixels.
        public var width: Int?

        /// Actual height of the image, in pixels.
        public var height: Int?

        /// Maximum display width.
        public var maxWidth: Int?

        /// Maximum display height.
        public var maxHeight: Int?

        /// Units of the maximum display width.
        public var maxWidthUnits: String?

        /// Units of the maximum display height.
        public var maxHeightUnits: String?

        /// Rendering style.
        public var style: String?

        /// Whether the image is mostly transparent and expects a light background.
        public var expectsLightBackground: Bool?

        /// Whether the image is mostly transparent and expects a dark background.
        public var expectsDarkBackground: Bool?
    }
}

extension Entry.Image: Entry.Common {}

public extension Entry {
    /// Gallery of images.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Gallery: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Images in the gallery.
        public var images: [Image]
    }
}

extension Entry.Gallery: Entry.Common {}

public extension Entry {
    /// Attack.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Attack: Equatable, Hashable, Sendable {
        /// Kind of attack.
        public enum AttackType: String, Codable, Sendable {
            /// Melee weapon attack.
            case melee = "MW"

            /// Ranged weapon attack.
            case ranged = "RW"
        }

        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Kind of attack.
        public var attackType: AttackType

        /// Description of the attack roll.
        public var attackEntries: [Entry]

        /// Description of the effect on a hit.
        public var hitEntries: [Entry]
    }
}

extension Entry.Attack: Entry.Common {}

public extension Entry {
    /// Inline statblock, with the data embedded.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct StatblockInline: Equatable, Hashable, Sendable {
        /// Embedded statblock data.
        public enum Content: Equatable, Hashable, Sendable {
            /// Creature statblock (`statblockType` of `monster`).
            case creature(Creature)

            // TODO: other statblock types, such as `spell`, `item` and `object`.

            /// Statblock of any other type, with its data ignored.
            case other(String)

            /// Value of `statblockType` for the content.
            public var statblockType: String {
                switch self {
                case .creature: "monster"
                case let .other(type): type
                }
            }
        }

        /// Embedded statblock data.
        @Init(label: "_")
        public var statblock: Content

        /// Sources the statblock depends on.
        public var dependencies: [String] = []

        /// Rendering style.
        public var style: String?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?
    }
}

public extension Entry {
    /// Statblock, by reference to its `tag` or `prop`.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Statblock: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Tag of the referenced statblock, such as `spell` or `creature`.
        public var tag: String?

        /// Property of the referenced statblock, such as `monsterFluff`.
        public var prop: String?

        /// Abbreviation of the referenced statblock, for tags referenced by abbreviation.
        public var abbreviation: String?

        /// Name to display in place of the statblock's name.
        public var displayName: String?

        /// Hash of the referenced statblock.
        public var hash: String?

        /// Rendering style.
        public var style: String?

        /// Size of the slot the statblock is rendered in.
        public var slotSize: String?

        /// Whether the statblock is collapsed by default.
        public var collapsed: Bool?

        /// Pantheon of a referenced deity.
        public var pantheon: String?

        /// Set of a referenced card.
        public var set: String?

        /// Short name of a referenced subclass.
        public var shortName: String?

        /// Class name of a referenced subclass.
        public var className: String?

        /// Class source of a referenced subclass.
        public var classSource: String?
    }
}

extension Entry.Statblock: Entry.Common {}

public extension Entry {
    /// Reference to a class feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefClassFeature: Codable, Equatable, Hashable, Sendable {
        /// UID of the class feature.
        @Init(label: "_")
        public var classFeature: String
    }
}

public extension Entry {
    /// Reference to a subclass feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefSubclassFeature: Codable, Equatable, Hashable, Sendable {
        /// UID of the subclass feature.
        @Init(label: "_")
        public var subclassFeature: String
    }
}

public extension Entry {
    /// Reference to an optional feature.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefOptionalFeature: Codable, Equatable, Hashable, Sendable {
        /// Parts of the optional feature to preserve when rendering.
        @MemberwiseInit(.public, optionalsDefaultNil: true)
        public struct Preserve: Codable, Equatable, Hashable, Sendable {
            /// Whether to preserve the prerequisite.
            public var prerequisite: Bool?

            /// Whether to preserve the resource consumption.
            public var consumes: Bool?
        }

        /// UID of the optional feature.
        @Init(label: "_")
        public var optionalFeature: String

        /// Name to display in place of the feature's name.
        public var name: String?

        /// Parts of the optional feature to preserve when rendering.
        public var preserve: Preserve?

        enum CodingKeys: String, CodingKey {
            case optionalFeature = "optionalfeature"
            case name
            case preserve
        }
    }
}

public extension Entry {
    /// Reference to a feat.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefFeat: Codable, Equatable, Hashable, Sendable {
        /// UID of the feat.
        @Init(label: "_")
        public var feat: String

        /// Name to display in place of the feat's name.
        public var name: String?
    }
}

public extension Entry {
    /// Flowchart.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Flowchart: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Blocks of the flowchart.
        public var blocks: [Entry]
    }
}

extension Entry.Flowchart: Entry.Common {}

public extension Entry {
    /// Flowchart block.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct FlowBlock: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Content of the block.
        public var entries: [Entry] = []
    }
}

extension Entry.FlowBlock: Entry.Common {}

public extension Entry {
    /// Recipe ingredient.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Ingredient: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Ingredient text.
        public var entry: Entry

        /// Scalable amounts, keyed by the number in `amountN`.
        public var amounts: [Int: Double] = [:]
    }
}

extension Entry.Ingredient: Entry.Common {}

public extension Entry {
    /// Wrapper around one or more entries.
    ///
    /// Exactly one of ``wrapped`` or ``wrappeds`` should be present.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Wrapper: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Single wrapped entry.
        public var wrapped: Entry?

        /// Multiple wrapped entries.
        public var wrappeds: [Entry] = []
    }
}

extension Entry.Wrapper: Entry.Common {}

/// Link to media.
public enum MediaHref: Equatable, Hashable, Sendable {
    /// Relative path with 5etools image archive.
    case path(String)

    /// External URL.
    case url(URL)
}
