//
//  Classes+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation

extension Classes {
    enum CodingKeys: String, CodingKey {
        case classes = "class"
        case subclasses = "subclass"
        case classFeatures = "classFeature"
        case subclassFeatures = "subclassFeature"
        case meta = "_meta"
    }
}

extension Classes: CopyDecodableContainer {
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
        classes = try container.decodeCopiesAndVersions(
            CharacterClass.self,
            forKey: .classes,
            configuration: configuration?.classes,
            unresolved: &unresolved,
        )
        subclasses = try container.decodeCopiesAndVersions(
            Subclass.self,
            forKey: .subclasses,
            configuration: configuration?.subclasses,
            unresolved: &unresolved,
        )
        classFeatures = try container.decodeCopies(
            ClassFeature.self,
            forKey: .classFeatures,
            configuration: configuration?.classFeatures,
            unresolved: &unresolved,
        )
        subclassFeatures = try container.decodeCopies(
            SubclassFeature.self,
            forKey: .subclassFeatures,
            configuration: configuration?.subclassFeatures,
            unresolved: &unresolved,
        )
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}
