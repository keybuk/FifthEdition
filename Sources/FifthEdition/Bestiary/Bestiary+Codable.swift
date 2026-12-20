//
//  Bestiary+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/3/26.
//

import Foundation

extension Bestiary {
    enum CodingKeys: String, CodingKey {
        case creature = "monster"
        case meta = "_meta"
    }
}

extension Bestiary: Decodable {
    /// Decodes a bestiary, resolving the copies whose parents it holds and leaving out the rest.
    ///
    /// - Parameter decoder: Decoder to read data from.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder) throws {
        try self.init(from: decoder, creatures: nil)
    }
}

extension Bestiary: DecodableWithConfiguration {
    /// Decodes a bestiary, resolving every copy with parents from the bestiary or the configuration.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Creatures from other bestiaries that the bestiary's creatures may copy.
    /// - Throws: ``UnresolvedCopiesError`` when a parent is in neither, and `DecodingError` when the data is not
    ///   valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        try self.init(from: decoder, creatures: configuration.creatures)
    }
}

private extension Bestiary {
    /// Decodes a bestiary, resolving copies with parents from the bestiary and from `creatures`.
    ///
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - creatures: Creatures from other bestiaries, or `nil` to leave out copies whose parent is not in the
    /// bestiary.
    /// - Throws: ``UnresolvedCopiesError`` when `creatures` is not `nil` and lacks a parent, and `DecodingError` when
    ///   the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, creatures: [UID: Creature]?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)

        // Read each creature's identity and parent first, keeping its decoder to decode it once its parent is known.
        var elements: [CreatureElement] = []
        if container.contains(.creature) {
            var creatureContainer = try container.nestedUnkeyedContainer(forKey: .creature)
            while !creatureContainer.isAtEnd {
                let decoder = try creatureContainer.superDecoder()
                try elements.append(CreatureElement(decoder: decoder))
            }
        }

        var resolver = CopyResolver(elements: elements, creatures: creatures ?? [:])
        creature = try elements.indices.compactMap { try resolver.creature(at: $0) }

        if creatures != nil, !resolver.missingCreatures.isEmpty {
            throw UnresolvedCopiesError(meta: meta, creatures: resolver.missingCreatures)
        }
    }
}

/// Creature of a bestiary read as far as its identity and parent, with the decoder to decode the rest.
private struct CreatureElement {
    /// Coding keys read before the creature is decoded.
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case copy = "_copy"
    }

    /// Instructions for copying the creature's parent, when it is a copy.
    var copy: Copy<Creature>?

    /// Decoder for the creature.
    var decoder: any Decoder

    /// Identity of the creature.
    var uid: UID

    /// Reads the identity and parent of a creature.
    /// - Parameter decoder: Decoder for the creature.
    /// - Throws: `DecodingError` when the creature has no name or source, or its ``Copy`` is not valid.
    init(decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        uid = try UID(
            container.decode(String.self, forKey: .name),
            source: container.decode(String.self, forKey: .source),
        )
        copy = try container.decodeIfPresent(Copy<Creature>.self, forKey: .copy)
        self.decoder = decoder
    }
}

/// Decodes the creatures of a bestiary, each after its parent.
private struct CopyResolver {
    /// Creatures from other bestiaries.
    let creatures: [UID: Creature]

    /// Creatures decoded so far, by index, with `nil` for those left out.
    private var decoded: [Int: Creature?] = [:]

    /// Indexes of the creatures being decoded, to find a copy that leads back to itself.
    private var decoding: Set<Int> = []

    /// Creatures of the bestiary, read as far as their identity and parent.
    let elements: [CreatureElement]

    /// Index of the first creature of the bestiary with each identity.
    let indexes: [UID: Int]

    /// Parents that are in neither the bestiary nor ``creatures``.
    private(set) var missingCreatures: Set<UID> = []

    /// Creates a resolver for the creatures of a bestiary.
    /// - Parameters:
    ///   - elements: Creatures of the bestiary.
    ///   - creatures: Creatures from other bestiaries.
    init(elements: [CreatureElement], creatures: [UID: Creature]) {
        self.elements = elements
        self.creatures = creatures
        indexes = elements.indices.reversed().reduce(into: [:]) { $0[elements[$1].uid] = $1 }
    }

    /// Returns the creature at an index, decoding its parent first when it is a copy.
    /// - Parameter index: Index of the creature in the bestiary.
    /// - Returns: The creature, or `nil` when it copies a creature that is missing.
    /// - Throws: `DecodingError` when the data is not valid, or a copy leads back to itself.
    mutating func creature(at index: Int) throws -> Creature? {
        if let creature = decoded[index] {
            return creature
        }

        let element = elements[index]
        guard !decoding.contains(index) else {
            throw DecodingError.dataCorrupted(DecodingError.Context(
                codingPath: element.decoder.codingPath,
                debugDescription: "Copy of \(element.uid.string) leads back to itself",
            ))
        }
        decoding.insert(index)
        defer { decoding.remove(index) }

        var parent: Creature?
        if let copy = element.copy {
            if let parentIndex = indexes[copy.uid] {
                parent = try creature(at: parentIndex)
            } else if let creature = creatures[copy.uid] {
                parent = creature
            } else {
                missingCreatures.insert(copy.uid)
            }

            // A copy of a missing creature is left out.
            guard parent != nil else {
                decoded[index] = .some(nil)
                return nil
            }
        }

        let creature = try Creature(
            from: element.decoder,
            configuration: Creature.DecodingConfiguration(parent: parent),
        )
        decoded[index] = creature
        return creature
    }
}
