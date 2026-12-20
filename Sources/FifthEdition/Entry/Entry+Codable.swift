//
//  Entry+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import Foundation

extension Entry: Codable {
    // swiftformat:disable docComments

    /// Coding keys shared by all entry objects, grouped by the first object to use each.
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
        let type = try container.decode(EntryType.self, forKey: .type)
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

extension Entry.Common {
    /// Decodes the properties that every kind of entry has.
    /// - Parameter container: Container holding the entry.
    /// - Throws: `DecodingError` if a property has the wrong type.
    mutating func decodeCommonProperties(from container: KeyedDecodingContainer<Entry.CodingKeys>) throws {
        name = try container.decodeIfPresent(String.self, forKey: .name)
        source = try container.decodeIfPresent(String.self, forKey: .source)
        page = try container.decodeIfPresent(Page.self, forKey: .page)
        inSrd = try container.decodeIfPresent(Reference.self, forKey: .inSrd)
        inSrd52 = try container.decodeIfPresent(Reference.self, forKey: .inSrd52)
        inBasicRules = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules)
        inBasicRules2024 = try container.decodeIfPresent(Bool.self, forKey: .inBasicRules2024)
        id = try container.decodeIfPresent(String.self, forKey: .id)
    }

    /// Encodes the properties that every kind of entry has.
    /// - Parameter container: Container to hold the entry.
    /// - Throws: `EncodingError` if a property cannot be encoded.
    func encodeCommonProperties(to container: inout KeyedEncodingContainer<Entry.CodingKeys>) throws {
        try container.encodeIfPresent(name, forKey: .name)
        try container.encodeIfPresent(source, forKey: .source)
        try container.encodeIfPresent(page, forKey: .page)
        try container.encodeIfPresent(inSrd, forKey: .inSrd)
        try container.encodeIfPresent(inSrd52, forKey: .inSrd52)
        try container.encodeIfPresent(inBasicRules, forKey: .inBasicRules)
        try container.encodeIfPresent(inBasicRules2024, forKey: .inBasicRules2024)
        try container.encodeIfPresent(id, forKey: .id)
    }
}

extension Entry.Entries: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decode([Entry].self, forKey: .entries)
        alias = try container.decodeIfPresent([String].self, forKey: .alias) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entries, forKey: .entries)
        try container.encodeIfPresent(!alias.isEmpty ? alias : nil, forKey: .alias)
        try container.encodeIfPresent(style, forKey: .style)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Homebrew: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        movedTo = try container.decodeIfPresent(Entry.self, forKey: .movedTo)
        oldEntries = try container.decodeIfPresent([Entry].self, forKey: .oldEntries) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(movedTo, forKey: .movedTo)
        try container.encodeIfPresent(!oldEntries.isEmpty ? oldEntries : nil, forKey: .oldEntries)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Quote: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decode([Entry].self, forKey: .entries)
        if let value = try? container.decodeIfPresent(String.self, forKey: .by) {
            by = [value]
        } else {
            by = try container.decodeIfPresent([String].self, forKey: .by) ?? []
        }
        from = try container.decodeIfPresent(String.self, forKey: .from)
        skipMarks = try container.decodeIfPresent(Bool.self, forKey: .skipMarks)
        skipItalics = try container.decodeIfPresent(Bool.self, forKey: .skipItalics)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entries, forKey: .entries)
        if by.count == 1 {
            try container.encode(by[0], forKey: .by)
        } else {
            try container.encodeIfPresent(!by.isEmpty ? by : nil, forKey: .by)
        }
        try container.encodeIfPresent(from, forKey: .from)
        try container.encodeIfPresent(skipMarks, forKey: .skipMarks)
        try container.encodeIfPresent(skipItalics, forKey: .skipItalics)
        try container.encodeIfPresent(style, forKey: .style)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Options: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        count = try container.decodeIfPresent(Int.self, forKey: .count)
        style = try container.decodeIfPresent(Entry.List.Style.self, forKey: .style)
        entries = try container.decode([Entry].self, forKey: .entries)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(count, forKey: .count)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encode(entries, forKey: .entries)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Table: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        caption = try container.decodeIfPresent(String.self, forKey: .caption)
        intro = try container.decodeIfPresent([Entry].self, forKey: .intro) ?? []
        outro = try container.decodeIfPresent([Entry].self, forKey: .outro) ?? []
        isStriped = try container.decodeIfPresent(Bool.self, forKey: .isStriped)
        isNameGenerator = try container.decodeIfPresent(Bool.self, forKey: .isNameGenerator)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        colLabels = try container.decodeIfPresent([Label].self, forKey: .colLabels) ?? []
        colLabelRows = try container.decodeIfPresent([[Label]].self, forKey: .colLabelRows) ?? []
        colStyles = try container.decodeIfPresent([String].self, forKey: .colStyles) ?? []
        rowLabels = try container.decodeIfPresent([String].self, forKey: .rowLabels) ?? []
        rowStyles = try container.decodeIfPresent([String].self, forKey: .rowStyles) ?? []
        rows = try container.decode([RowItem].self, forKey: .rows)
        footnotes = try container.decodeIfPresent([Entry].self, forKey: .footnotes) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(caption, forKey: .caption)
        try container.encodeIfPresent(!intro.isEmpty ? intro : nil, forKey: .intro)
        try container.encodeIfPresent(!outro.isEmpty ? outro : nil, forKey: .outro)
        try container.encodeIfPresent(isStriped, forKey: .isStriped)
        try container.encodeIfPresent(isNameGenerator, forKey: .isNameGenerator)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(!colLabels.isEmpty ? colLabels : nil, forKey: .colLabels)
        try container.encodeIfPresent(!colLabelRows.isEmpty ? colLabelRows : nil, forKey: .colLabelRows)
        try container.encodeIfPresent(!colStyles.isEmpty ? colStyles : nil, forKey: .colStyles)
        try container.encodeIfPresent(!rowLabels.isEmpty ? rowLabels : nil, forKey: .rowLabels)
        try container.encodeIfPresent(!rowStyles.isEmpty ? rowStyles : nil, forKey: .rowStyles)
        try container.encode(rows, forKey: .rows)
        try container.encodeIfPresent(!footnotes.isEmpty ? footnotes : nil, forKey: .footnotes)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Table.Label: Codable {
    public init(from decoder: any Decoder) throws {
        if let value = try? decoder.singleValueContainer().decode(String.self) {
            self = .string(value)
        } else {
            self = try .header(Entry.Table.HeaderCell(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .string(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .header(value):
            try value.encode(to: encoder)
        }
    }
}

extension Entry.Table.RowItem: Codable {
    public init(from decoder: any Decoder) throws {
        if (try? decoder.unkeyedContainer()) != nil {
            self = try .cells(decoder.singleValueContainer().decode([Entry].self))
        } else {
            self = try .row(Entry.Table.Row(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .cells(value):
            var container = encoder.singleValueContainer()
            try container.encode(value)
        case let .row(value):
            try Entry.tableRow(value).encode(to: encoder)
        }
    }
}

extension Entry.Table.Row: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        row = try container.decode([Entry].self, forKey: .row)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encode(row, forKey: .row)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Table.HeaderCell: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(String.self, forKey: .entry)
        width = try container.decodeIfPresent(Int.self, forKey: .width)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        // Header cells are not part of the top-level entry union, so encode their type here.
        try container.encode("cellHeader", forKey: .type)
        try container.encode(entry, forKey: .entry)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(style, forKey: .style)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Table.Cell: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decodeIfPresent(Entry.self, forKey: .entry)
        width = try container.decodeIfPresent(Int.self, forKey: .width)
        roll = try container.decodeIfPresent(Roll.self, forKey: .roll)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(entry, forKey: .entry)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(roll, forKey: .roll)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Table.Cell.Roll: Codable {
    enum CodingKeys: String, CodingKey {
        case min
        case max
        case exact
        case pad
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let pad = try container.decodeIfPresent(Bool.self, forKey: .pad)
        if let exact = try container.decodeIfPresent(Int.self, forKey: .exact) {
            self = .exact(exact, pad: pad)
        } else {
            self = try .range(
                min: container.decode(Int.self, forKey: .min),
                max: container.decode(Int.self, forKey: .max),
                pad: pad,
            )
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .range(min, max, pad):
            try container.encode(min, forKey: .min)
            try container.encode(max, forKey: .max)
            try container.encodeIfPresent(pad, forKey: .pad)
        case let .exact(exact, pad):
            try container.encode(exact, forKey: .exact)
            try container.encodeIfPresent(pad, forKey: .pad)
        }
    }
}

extension Entry.TableGroup: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        tables = try container.decode([Entry.Table].self, forKey: .tables)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(tables.map(Entry.table), forKey: .tables)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.List: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        items = try container.decode([Entry].self, forKey: .items)
        style = try container.decodeIfPresent(Entry.List.Style.self, forKey: .style)
        columns = try container.decodeIfPresent(Int.self, forKey: .columns)
        start = try container.decodeIfPresent(Int.self, forKey: .start)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(items, forKey: .items)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(columns, forKey: .columns)
        try container.encodeIfPresent(start, forKey: .start)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Bonus: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        value = try container.decode(Int.self, forKey: .value)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(value, forKey: .value)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Dice: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        toRoll = try container.decodeIfPresent([Roll].self, forKey: .toRoll) ?? []
        rollable = try container.decodeIfPresent(Bool.self, forKey: .rollable)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(!toRoll.isEmpty ? toRoll : nil, forKey: .toRoll)
        try container.encodeIfPresent(rollable, forKey: .rollable)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.AbilityFormula: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        attributes = try container.decode([String].self, forKey: .attributes)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(attributes, forKey: .attributes)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.AbilityGeneric: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(String.self, forKey: .entry)
        attributes = try container.decodeIfPresent([String].self, forKey: .attributes) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try container.encodeIfPresent(!attributes.isEmpty ? attributes : nil, forKey: .attributes)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Link: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(String.self, forKey: .entry)
        href = try container.decode(Href.self, forKey: .href)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try container.encode(href, forKey: .href)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Link.Href: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case url
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let url = try container.decodeIfPresent(URL.self, forKey: .url) {
            self = .external(url)
        } else {
            self = try .internal(Entry.Link.Internal(from: decoder))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        switch self {
        case let .internal(value):
            try value.encode(to: encoder)
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("internal", forKey: .type)
        case let .external(url):
            var container = encoder.container(keyedBy: CodingKeys.self)
            try container.encode("external", forKey: .type)
            try container.encode(url, forKey: .url)
        }
    }
}

extension Entry.Link.Internal: Codable {
    enum CodingKeys: String, CodingKey {
        case path
        case hash
        case hashPreEncoded
        case subhashes
        case hover
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        path = try container.decode(String.self, forKey: .path)
        hash = try container.decodeIfPresent(String.self, forKey: .hash)
        hashPreEncoded = try container.decodeIfPresent(Bool.self, forKey: .hashPreEncoded)
        subhashes = try container.decodeIfPresent([Subhash].self, forKey: .subhashes) ?? []
        hover = try container.decodeIfPresent(Hover.self, forKey: .hover)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(path, forKey: .path)
        try container.encodeIfPresent(hash, forKey: .hash)
        try container.encodeIfPresent(hashPreEncoded, forKey: .hashPreEncoded)
        try container.encodeIfPresent(!subhashes.isEmpty ? subhashes : nil, forKey: .subhashes)
        try container.encodeIfPresent(hover, forKey: .hover)
    }
}

extension Entry.Link.Internal.Subhash: Codable {
    enum CodingKeys: String, CodingKey {
        case key
        case value
        case values
        case preEncoded
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        key = try container.decode(String.self, forKey: .key)
        if let value = try container.decodeIfPresent(String.self, forKey: .value) {
            values = [value]
        } else {
            values = try container.decode([String].self, forKey: .values)
        }
        preEncoded = try container.decodeIfPresent(Bool.self, forKey: .preEncoded)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(key, forKey: .key)
        try container.encode(values, forKey: .values)
        try container.encodeIfPresent(preEncoded, forKey: .preEncoded)
    }
}

extension Entry.OptFeature: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        prerequisite = try container.decodeIfPresent(String.self, forKey: .prerequisite)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(prerequisite, forKey: .prerequisite)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Item: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decodeIfPresent(Entry.self, forKey: .entry)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        nameDot = try container.decodeIfPresent(Bool.self, forKey: .nameDot)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(entry, forKey: .entry)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(nameDot, forKey: .nameDot)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.ItemSpell: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(Entry.self, forKey: .entry)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Image: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        href = try container.decode(MediaHref.self, forKey: .href)
        hrefThumbnail = try container.decodeIfPresent(MediaHref.self, forKey: .hrefThumbnail)
        title = try container.decodeIfPresent(String.self, forKey: .title)
        credit = try container.decodeIfPresent(String.self, forKey: .credit)
        altText = try container.decodeIfPresent(String.self, forKey: .altText)
        imageType = try container.decodeIfPresent(ImageType.self, forKey: .imageType)
        grid = try container.decodeIfPresent(Grid.self, forKey: .grid)
        mapRegions = try container.decodeIfPresent([MapRegion].self, forKey: .mapRegions) ?? []
        labelMapRegions = try container.decodeIfPresent(Bool.self, forKey: .labelMapRegions)
        mapParent = try container.decodeIfPresent(MapParent.self, forKey: .mapParent)
        mapName = try container.decodeIfPresent(String.self, forKey: .mapName)
        width = try container.decodeIfPresent(Int.self, forKey: .width)
        height = try container.decodeIfPresent(Int.self, forKey: .height)
        maxWidth = try container.decodeIfPresent(Int.self, forKey: .maxWidth)
        maxHeight = try container.decodeIfPresent(Int.self, forKey: .maxHeight)
        maxWidthUnits = try container.decodeIfPresent(String.self, forKey: .maxWidthUnits)
        maxHeightUnits = try container.decodeIfPresent(String.self, forKey: .maxHeightUnits)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        expectsLightBackground = try container.decodeIfPresent(Bool.self, forKey: .expectsLightBackground)
        expectsDarkBackground = try container.decodeIfPresent(Bool.self, forKey: .expectsDarkBackground)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(href, forKey: .href)
        try container.encodeIfPresent(hrefThumbnail, forKey: .hrefThumbnail)
        try container.encodeIfPresent(title, forKey: .title)
        try container.encodeIfPresent(credit, forKey: .credit)
        try container.encodeIfPresent(altText, forKey: .altText)
        try container.encodeIfPresent(imageType, forKey: .imageType)
        try container.encodeIfPresent(grid, forKey: .grid)
        try container.encodeIfPresent(!mapRegions.isEmpty ? mapRegions : nil, forKey: .mapRegions)
        try container.encodeIfPresent(labelMapRegions, forKey: .labelMapRegions)
        try container.encodeIfPresent(mapParent, forKey: .mapParent)
        try container.encodeIfPresent(mapName, forKey: .mapName)
        try container.encodeIfPresent(width, forKey: .width)
        try container.encodeIfPresent(height, forKey: .height)
        try container.encodeIfPresent(maxWidth, forKey: .maxWidth)
        try container.encodeIfPresent(maxHeight, forKey: .maxHeight)
        try container.encodeIfPresent(maxWidthUnits, forKey: .maxWidthUnits)
        try container.encodeIfPresent(maxHeightUnits, forKey: .maxHeightUnits)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(expectsLightBackground, forKey: .expectsLightBackground)
        try container.encodeIfPresent(expectsDarkBackground, forKey: .expectsDarkBackground)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Image.MapRegion: Codable {
    enum CodingKeys: String, CodingKey {
        case area
        case points
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        area = try container.decodeIfPresent(String.self, forKey: .area)
        points = try container.decodeIfPresent([[Int]].self, forKey: .points) ?? []
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(area, forKey: .area)
        try container.encodeIfPresent(!points.isEmpty ? points : nil, forKey: .points)
    }
}

extension Entry.Gallery: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        images = try container.decode([Entry.Image].self, forKey: .images)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(images.map(Entry.image), forKey: .images)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Attack: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        attackType = try container.decode(AttackType.self, forKey: .attackType)
        attackEntries = try container.decode([Entry].self, forKey: .attackEntries)
        hitEntries = try container.decode([Entry].self, forKey: .hitEntries)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(attackType, forKey: .attackType)
        try container.encode(attackEntries, forKey: .attackEntries)
        try container.encode(hitEntries, forKey: .hitEntries)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.StatblockInline: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        let statblockType = try container.decode(String.self, forKey: .statblockType)
        switch statblockType {
        case "monster":
            statblock = try .creature(container.decode(Creature.self, forKey: .statblockData))
        default:
            statblock = .other(statblockType)
        }
        dependencies = try container.decodeIfPresent([String].self, forKey: .dependencies) ?? []
        style = try container.decodeIfPresent(String.self, forKey: .style)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(statblock.statblockType, forKey: .statblockType)
        switch statblock {
        case let .creature(value): try container.encode(value, forKey: .statblockData)
        case .other: break
        }
        try container.encodeIfPresent(!dependencies.isEmpty ? dependencies : nil, forKey: .dependencies)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(collapsed, forKey: .collapsed)
    }
}

extension Entry.Statblock: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        tag = try container.decodeIfPresent(String.self, forKey: .tag)
        prop = try container.decodeIfPresent(String.self, forKey: .prop)
        abbreviation = try container.decodeIfPresent(String.self, forKey: .abbreviation)
        displayName = try container.decodeIfPresent(String.self, forKey: .displayName)
        hash = try container.decodeIfPresent(String.self, forKey: .hash)
        style = try container.decodeIfPresent(String.self, forKey: .style)
        slotSize = try container.decodeIfPresent(String.self, forKey: .slotSize)
        collapsed = try container.decodeIfPresent(Bool.self, forKey: .collapsed)
        pantheon = try container.decodeIfPresent(String.self, forKey: .pantheon)
        set = try container.decodeIfPresent(String.self, forKey: .set)
        shortName = try container.decodeIfPresent(String.self, forKey: .shortName)
        className = try container.decodeIfPresent(String.self, forKey: .className)
        classSource = try container.decodeIfPresent(String.self, forKey: .classSource)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(tag, forKey: .tag)
        try container.encodeIfPresent(prop, forKey: .prop)
        try container.encodeIfPresent(abbreviation, forKey: .abbreviation)
        try container.encodeIfPresent(displayName, forKey: .displayName)
        try container.encodeIfPresent(hash, forKey: .hash)
        try container.encodeIfPresent(style, forKey: .style)
        try container.encodeIfPresent(slotSize, forKey: .slotSize)
        try container.encodeIfPresent(collapsed, forKey: .collapsed)
        try container.encodeIfPresent(pantheon, forKey: .pantheon)
        try container.encodeIfPresent(set, forKey: .set)
        try container.encodeIfPresent(shortName, forKey: .shortName)
        try container.encodeIfPresent(className, forKey: .className)
        try container.encodeIfPresent(classSource, forKey: .classSource)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Flowchart: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        blocks = try container.decode([Entry].self, forKey: .blocks)
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(blocks, forKey: .blocks)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.FlowBlock: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try encodeCommonProperties(to: &container)
    }
}

extension Entry.Ingredient: Codable {
    /// Prefix of the keys that hold the amounts of an ingredient, such as `amount1`.
    static let amountPrefix = "amount"

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        entry = try container.decode(Entry.self, forKey: .entry)
        try decodeCommonProperties(from: container)

        let amountsContainer = try decoder.container(keyedBy: DynamicCodingKey.self)
        for key in amountsContainer.allKeys where key.stringValue.hasPrefix(Self.amountPrefix) {
            guard let index = Int(key.stringValue.dropFirst(Self.amountPrefix.count)) else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: amountsContainer,
                    debugDescription: "Unknown ingredient amount: \(key.stringValue)",
                )
            }
            amounts[index] = try amountsContainer.decode(Double.self, forKey: key)
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encode(entry, forKey: .entry)
        try encodeCommonProperties(to: &container)

        if !amounts.isEmpty {
            var amountsContainer = encoder.container(keyedBy: DynamicCodingKey.self)
            for (index, amount) in amounts {
                try amountsContainer.encode(amount, forKey: DynamicCodingKey("\(Self.amountPrefix)\(index)"))
            }
        }
    }
}

extension Entry.Wrapper: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: Entry.CodingKeys.self)
        wrapped = try container.decodeIfPresent(Entry.self, forKey: .wrapped)
        wrappeds = try container.decodeIfPresent([Entry].self, forKey: .wrappeds) ?? []
        try decodeCommonProperties(from: container)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: Entry.CodingKeys.self)
        try container.encodeIfPresent(wrapped, forKey: .wrapped)
        try container.encodeIfPresent(!wrappeds.isEmpty ? wrappeds : nil, forKey: .wrappeds)
        try encodeCommonProperties(to: &container)
    }
}

extension MediaHref: Codable {
    enum CodingKeys: String, CodingKey {
        case type
        case path
        case url
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        if let url = try? container.decode(URL.self, forKey: .url) {
            self = .url(url)
        } else {
            self = try .path(container.decode(String.self, forKey: .path))
        }
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        switch self {
        case let .url(url):
            try container.encode("external", forKey: .type)
            try container.encode(url, forKey: .url)
        case let .path(path):
            try container.encode("internal", forKey: .type)
            try container.encode(path, forKey: .path)
        }
    }
}
