//
//  Card+Identifier+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

extension Card.Identifier: CodingKeyRepresentable {
    public var codingKey: any CodingKey {
        // Cards are always identified in lowercase as keys. English names not localized.
        DynamicCodingKey(stringValue: string.lowercased())
    }

    /// Initialize from a coding key holding the identifier in its string format.
    public init?(codingKey: some CodingKey) {
        self.init(string: codingKey.stringValue)
    }
}
