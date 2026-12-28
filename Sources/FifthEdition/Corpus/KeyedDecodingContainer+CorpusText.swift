//
//  KeyedDecodingContainer+CorpusText.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension KeyedDecodingContainer {
    /// Decodes the text of books or adventures, and adds it to them.
    /// - Parameters:
    ///   - key: Key of the text.
    ///   - corpora: Books or adventures from the container.
    ///   - others: Books or adventures from another container, that the text may be of instead.
    /// - Returns: The books or adventures from the container, with their text, followed by each of the others that the
    ///   container has text for, with that text.
    /// - Throws: `DecodingError` when the data is not valid, or there is text for an unknown book or adventure.
    func decodeText<Content: PublishedCorpus>(
        forKey key: Key,
        of corpora: [Content],
        or others: [Content] = [],
    ) throws -> [Content] {
        // [{"id": "PHB", "source": "PHB", "data": [{"type": "section", "name": "Preface", "entries": [...]}]}]
        let texts = try decodeIfPresent([CorpusText].self, forKey: key) ?? []
        return try texts.reduce(into: corpora) { corpora, text in
            if let index = corpora.firstIndex(where: { $0.id == text.id }) {
                corpora[index].entries = text.entries
            } else if var corpus = others.first(where: { $0.id == text.id }) {
                corpus.entries = text.entries
                corpora.append(corpus)
            } else {
                throw DecodingError.dataCorruptedError(
                    forKey: key,
                    in: self,
                    debugDescription: "Text of unknown book or adventure \(text.id)",
                )
            }
        }
    }
}
