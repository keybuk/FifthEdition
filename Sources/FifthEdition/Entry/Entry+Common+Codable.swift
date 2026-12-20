//
//  Entry+Common+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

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
