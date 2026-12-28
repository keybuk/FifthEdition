//
//  MagicItemTable+TableType+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension MagicItemTable.TableType: Codable {
    public init(from decoder: any Decoder) throws {
        let container = try decoder.singleValueContainer()
        let string = try container.decode(String.self)
        guard let type = Self(string: string) else {
            throw DecodingError.dataCorruptedError(
                in: container,
                debugDescription: "Unknown type of magic item table: \(string)",
            )
        }

        self = type
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(string)
    }
}

extension MagicItemTable.TableType {
    /// Initialize from a string.
    /// - Parameter string: Letter of the table, or its theme and rarity or levels, separated by a period.
    init?(string: String) {
        let parts = string.split(separator: ".", maxSplits: 1, omittingEmptySubsequences: false).map(String.init)
        switch (parts[0], parts.dropFirst().first) {
        case let (letter, nil):
            // "A"
            guard let letter = MagicItemTable.Letter(rawValue: letter) else { return nil }
            self = .lettered(letter)
        case let ("byLevel", levels?):
            // "byLevel.1-4"
            let bounds = levels.split(separator: "-", omittingEmptySubsequences: false).compactMap { Int($0) }
            guard bounds.count == 2, bounds[0] <= bounds[1] else { return nil }
            self = .levels(bounds[0]...bounds[1])
        case let (theme, rarity?):
            // "arcana.very rare"
            guard let theme = MagicItemTable.Theme(rawValue: theme), let rarity = Rarity(rawValue: rarity)
            else { return nil }
            self = .themed(theme, rarity)
        }
    }

    /// String that the type is initialized from.
    var string: String {
        switch self {
        case let .levels(levels): "byLevel.\(levels.lowerBound)-\(levels.upperBound)"
        case let .lettered(letter): letter.rawValue
        case let .themed(theme, rarity): "\(theme.rawValue).\(rarity.rawValue)"
        }
    }
}
