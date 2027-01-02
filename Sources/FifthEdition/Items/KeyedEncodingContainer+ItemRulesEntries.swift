//
//  KeyedEncodingContainer+ItemRulesEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedEncodingContainer {
    /// Encodes the rules text of a type or property of items, if it has any.
    /// - Parameters:
    ///   - entries: Rules text.
    ///   - key: The key to associate the text with.
    ///   - templateKey: The key to associate the text with instead when it has values of the item to fill in.
    /// - Throws: `EncodingError` when the text can't be encoded.
    mutating func encodeItemRulesEntriesIfPresent(
        _ entries: [Entry],
        forKey key: Key,
        orTemplateForKey templateKey: Key,
    ) throws {
        guard !entries.isEmpty else { return }

        // "This weapon adds {{item.reach}} feet to your reach."
        let isTemplate = entries.contains { $0 != $0.replacing("{{", with: "") }
        try encode(entries, forKey: isTemplate ? templateKey : key)
    }
}
