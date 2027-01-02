//
//  KeyedDecodingContainer+ItemTypes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

extension KeyedDecodingContainer {
    /// Decodes rules for types of item, giving each that shares the text of another that text.
    /// - Parameters:
    ///   - key: Key of the rules.
    ///   - editions: Edition of each source, for the rules that don't say which they are for.
    /// - Returns: The rules in order, or none when the key is absent.
    /// - Throws: `DecodingError` when the data is not valid, or a type shares the text of one that isn't in it.
    func decodeItemTypes(forKey key: Key, editions: SourceEditions) throws -> [ItemType.Rules] {
        let types = try decodeContentsIfPresent(ItemType.Rules.self, forKey: key, editions: editions)
        return try types.map { rules in
            guard let copyOf = rules.copyOf else { return rules }

            guard let parent = types.first(where: { $0.type == copyOf.value && $0.source == copyOf.source }) else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: self,
                    debugDescription: "Copy of unknown type: \(copyOf.uid.string)",
                )
            }
            var rules = rules
            rules.entries = parent.entries
            return rules
        }
    }
}
