//
//  KeyedDecodingContainer+ItemRulesEntries.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes the rules text of a type or property of items, if present, from either of the keys that may hold it.
    /// - Parameters:
    ///   - key: The key that the text is associated with.
    ///   - templateKey: The key that text with values of the item to fill in is associated with.
    /// - Returns: Rules text, or an empty array when both keys are absent.
    /// - Throws: `DecodingError` when the text isn't valid.
    func decodeItemRulesEntriesIfPresent(forKey key: Key, orTemplateForKey templateKey: Key) throws -> [Entry] {
        // "entriesTemplate": ["This weapon adds {{item.reach}} feet to your reach."]
        try decodeIfPresent([Entry].self, forKey: templateKey) ?? decodeIfPresent([Entry].self, forKey: key) ?? []
    }
}
