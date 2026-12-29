//
//  Entry+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

extension Entry: Codable {
    // swiftformat:disable docComments

    /// Coding keys shared by all types of entry, grouped by the first type to use each.
    enum CodingKeys: String, CodingKey {
        case type

        // Common.
        case name
        case source
        case page
        case inSrd = "srd"
        case inSrd52 = "srd52"
        case inBasicRules = "basicRules"
        case inBasicRules2024 = "basicRules2024"
        case id

        // Entries.
        case entries
        case alias
        case style

        // Homebrew.
        case movedTo
        case oldEntries

        // Quote.
        case by
        case from
        case skipMarks
        case skipItalics

        // Options.
        case count

        // Table.
        case caption
        case intro
        case outro
        case isStriped
        case isNameGenerator
        case colLabels
        case colLabelRows
        case colStyles
        case rowLabels
        case rowStyles
        case rows
        case footnotes

        // Table.Row.
        case row

        // Table.HeaderCell.
        case entry
        case width

        // Table.Cell.
        case roll

        // TableGroup.
        case tables

        // List.
        case items
        case columns
        case start

        // Bonus.
        case value

        // Dice.
        case toRoll
        case rollable

        // AbilityFormula.
        case attributes

        // Link.
        case href

        // OptFeature.
        case prerequisite

        // Item.
        case nameDot

        // Image.
        case hrefThumbnail
        case title
        case credit
        case altText
        case imageType
        case grid
        case mapRegions
        case labelMapRegions
        case mapParent
        case mapName
        case height
        case maxWidth
        case maxHeight
        case maxWidthUnits
        case maxHeightUnits
        case expectsLightBackground
        case expectsDarkBackground

        // Gallery.
        case images

        // Attack.
        case attackType
        case attackEntries
        case hitEntries

        // StatblockInline.
        case statblockType
        case statblockData
        case copyOf = "_copyOf"
        case dependencies
        case collapsed

        // Statblock.
        case tag
        case prop
        case abbreviation
        case displayName
        case hash
        case slotSize
        case pantheon
        case set
        case shortName
        case className
        case classSource

        // Flowchart.
        case blocks

        // Wrapper.
        case wrapped
        case wrappeds
    }

    // swiftformat:enable docComments

    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            self = .string(value)
            return
        } else if let value = try? decoder.singleValueContainer().decode(Int.self) {
            self = .integer(value)
            return
        }

        let container = try decoder.container(keyedBy: CodingKeys.self)
        // An entry without a type is a block of entries, as in the versions of Magic Initiate.
        let type = try container.decodeIfPresent(EntryType.self, forKey: .type) ?? .entries
        switch type {
        case .abilityAttackMod: self = try .abilityAttackMod(AbilityFormula(from: decoder))
        case .abilityDc: self = try .abilityDc(AbilityFormula(from: decoder))
        case .abilityGeneric: self = try .abilityGeneric(AbilityGeneric(from: decoder))
        case .actions: self = try .actions(Entries(from: decoder))
        case .attack: self = try .attack(Attack(from: decoder))
        case .bonus: self = try .bonus(Bonus(from: decoder))
        case .bonusSpeed: self = try .bonusSpeed(Bonus(from: decoder))
        case .dice: self = try .dice(Dice(from: decoder))
        case .entries: self = try .entries(Entries(from: decoder))
        case .flowBlock: self = try .flowBlock(FlowBlock(from: decoder))
        case .flowchart: self = try .flowchart(Flowchart(from: decoder))
        case .gallery: self = try .gallery(Gallery(from: decoder))
        case .homebrew: self = try .homebrew(Homebrew(from: decoder))
        case .hr: self = .hr
        case .image: self = try .image(Image(from: decoder))
        case .ingredient: self = try .ingredient(Ingredient(from: decoder))
        case .inline: self = try .inline(Entries(from: decoder))
        case .inlineBlock: self = try .inlineBlock(Entries(from: decoder))
        case .inset: self = try .inset(Entries(from: decoder))
        case .insetReadaloud: self = try .insetReadaloud(Entries(from: decoder))
        case .item: self = try .item(Item(from: decoder))
        case .itemSpell: self = try .itemSpell(ItemSpell(from: decoder))
        case .itemSub: self = try .itemSub(Item(from: decoder))
        case .link: self = try .link(Link(from: decoder))
        case .list: self = try .list(List(from: decoder))
        case .optFeature: self = try .optFeature(OptFeature(from: decoder))
        case .options: self = try .options(Options(from: decoder))
        case .quote: self = try .quote(Quote(from: decoder))
        case .refClassFeature: self = try .refClassFeature(RefClassFeature(from: decoder))
        case .refFeat: self = try .refFeat(RefFeat(from: decoder))
        case .refOptionalFeature: self = try .refOptionalFeature(RefOptionalFeature(from: decoder))
        case .refSubclassFeature: self = try .refSubclassFeature(RefSubclassFeature(from: decoder))
        case .section: self = try .section(Entries(from: decoder))
        case .spellcasting: self = try .spellcasting(Spellcasting(from: decoder))
        case .statblock: self = try .statblock(Statblock(from: decoder))
        case .statblockInline: self = try .statblockInline(StatblockInline(from: decoder))
        case .table: self = try .table(Table(from: decoder))
        case .tableCell: self = try .tableCell(Table.Cell(from: decoder))
        case .tableGroup: self = try .tableGroup(TableGroup(from: decoder))
        case .tableRow: self = try .tableRow(Table.Row(from: decoder))
        case .variant: self = try .variant(Entries(from: decoder))
        case .variantInner: self = try .variantInner(Entries(from: decoder))
        case .variantSub: self = try .variantSub(Entries(from: decoder))
        case .wrapper: self = try .wrapper(Wrapper(from: decoder))
        default:
            throw DecodingError.dataCorruptedError(
                forKey: .type,
                in: container,
                debugDescription: "Unknown entry type: \(type.rawValue)",
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .string(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
            return
        case let .integer(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
            return
        case let .abilityAttackMod(value):
            try value.encode(to: encoder)
        case let .abilityDc(value):
            try value.encode(to: encoder)
        case let .abilityGeneric(value):
            try value.encode(to: encoder)
        case let .actions(value):
            try value.encode(to: encoder)
        case let .attack(value):
            try value.encode(to: encoder)
        case let .bonus(value):
            try value.encode(to: encoder)
        case let .bonusSpeed(value):
            try value.encode(to: encoder)
        case let .dice(value):
            try value.encode(to: encoder)
        case let .entries(value):
            try value.encode(to: encoder)
        case let .flowBlock(value):
            try value.encode(to: encoder)
        case let .flowchart(value):
            try value.encode(to: encoder)
        case let .gallery(value):
            try value.encode(to: encoder)
        case let .homebrew(value):
            try value.encode(to: encoder)
        case .hr:
            break
        case let .image(value):
            try value.encode(to: encoder)
        case let .ingredient(value):
            try value.encode(to: encoder)
        case let .inline(value):
            try value.encode(to: encoder)
        case let .inlineBlock(value):
            try value.encode(to: encoder)
        case let .inset(value):
            try value.encode(to: encoder)
        case let .insetReadaloud(value):
            try value.encode(to: encoder)
        case let .item(value):
            try value.encode(to: encoder)
        case let .itemSpell(value):
            try value.encode(to: encoder)
        case let .itemSub(value):
            try value.encode(to: encoder)
        case let .link(value):
            try value.encode(to: encoder)
        case let .list(value):
            try value.encode(to: encoder)
        case let .optFeature(value):
            try value.encode(to: encoder)
        case let .options(value):
            try value.encode(to: encoder)
        case let .quote(value):
            try value.encode(to: encoder)
        case let .refClassFeature(value):
            try value.encode(to: encoder)
        case let .refFeat(value):
            try value.encode(to: encoder)
        case let .refOptionalFeature(value):
            try value.encode(to: encoder)
        case let .refSubclassFeature(value):
            try value.encode(to: encoder)
        case let .section(value):
            try value.encode(to: encoder)
        case let .spellcasting(value):
            try value.encode(to: encoder)
        case let .statblock(value):
            try value.encode(to: encoder)
        case let .statblockInline(value):
            try value.encode(to: encoder)
        case let .table(value):
            try value.encode(to: encoder)
        case let .tableCell(value):
            try value.encode(to: encoder)
        case let .tableGroup(value):
            try value.encode(to: encoder)
        case let .tableRow(value):
            try value.encode(to: encoder)
        case let .variant(value):
            try value.encode(to: encoder)
        case let .variantInner(value):
            try value.encode(to: encoder)
        case let .variantSub(value):
            try value.encode(to: encoder)
        case let .wrapper(value):
            try value.encode(to: encoder)
        }

        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(type, forKey: .type)
    }
}
