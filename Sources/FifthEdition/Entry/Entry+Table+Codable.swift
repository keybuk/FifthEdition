//
//  Entry+Table+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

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
        colStyles = try container.decodeIfPresent([ColumnStyle].self, forKey: .colStyles) ?? []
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
        style = try container.decodeIfPresent(Style.self, forKey: .style)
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
        style = try container.decodeIfPresent(Entry.Table.ColumnStyle.self, forKey: .style)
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
