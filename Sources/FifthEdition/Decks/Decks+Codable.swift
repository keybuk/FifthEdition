//
//  Decks+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation

extension Decks {
    enum CodingKeys: String, CodingKey {
        case decks = "deck"
        case cards = "card"
        case meta = "_meta"
    }
}

extension Decks: CopyDecodableContainer {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent, and `DecodingError`
    ///   when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        decks = try container.decodeCopies(
            Deck.self,
            forKey: .decks,
            configuration: configuration?.decks,
            unresolved: &unresolved,
        )
        cards = try container.decodeCopies(
            Card.self,
            forKey: .cards,
            configuration: configuration?.cards,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
