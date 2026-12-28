//
//  KeyedEncodingContainer+CorpusText.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension KeyedEncodingContainer {
    /// Encodes the text of the books or adventures that have any.
    /// - Parameters:
    ///   - corpora: Books or adventures to encode the text of.
    ///   - key: Key of the text.
    /// - Throws: `EncodingError` when the text can't be encoded.
    mutating func encodeText(of corpora: [some PublishedCorpus], forKey key: Key) throws {
        let texts = corpora.filter { !$0.entries.isEmpty }.map {
            CorpusText(id: $0.id, source: $0.source, entries: $0.entries)
        }
        try encodeIfPresent(!texts.isEmpty ? texts : nil, forKey: key)
    }
}
