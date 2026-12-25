//
//  VersionElement.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

/// Version of some content, read only as far as the decoder that holds it.
///
/// A version states what differs from the content it is a version of, with the changes and preserved properties of a
/// ``Copy``. An abstract version makes one version for each of its implementations, with each `{{variable}}` in its
/// strings filled from the implementation's values, and anything else that the implementation states in place of what
/// the abstract version does.
struct VersionElement {
    /// Decoder for the version.
    var decoder: any Decoder
}

extension VersionElement {
    /// Coding keys read before a version is decoded.
    enum CodingKeys: String, CodingKey {
        case versions = "_versions"
        case abstract = "_abstract"
        case implementations = "_implementations"
        case variables = "_variables"
        case name
        case source
    }
}

extension VersionElement {
    /// Reads the versions of content.
    /// - Parameter decoder: Decoder of the content.
    /// - Returns: The versions, in order, with one for each implementation of an abstract version.
    /// - Throws: `DecodingError` when a version is not valid.
    static func elements(from decoder: any Decoder) throws -> [Self] {
        // Each item of _versions is content with the _mod and _preserve of a copy, or an abstract version:
        // {"_abstract": {...}, "_implementations": [{"_variables": {...}, ...}]}.
        let container = try decoder.container(keyedBy: CodingKeys.self)
        guard container.contains(.versions) else { return [] }

        // A version that states no source has that of the content.
        let contentDecoder = decoder
        let contentKeys: Set = [CodingKeys.source.stringValue]

        var versionsContainer = try container.nestedUnkeyedContainer(forKey: .versions)
        var elements: [Self] = []
        while !versionsContainer.isAtEnd {
            let decoder = try versionsContainer.superDecoder()
            let versionContainer = try decoder.container(keyedBy: CodingKeys.self)
            guard versionContainer.contains(.abstract) else {
                elements.append(Self(
                    decoder: OverridingDecoder(decoder, overriding: contentDecoder, keys: contentKeys),
                ))
                continue
            }

            let abstractDecoder = try OverridingDecoder(
                versionContainer.superDecoder(forKey: .abstract),
                overriding: contentDecoder,
                keys: contentKeys,
            )
            var implementationsContainer = try versionContainer.nestedUnkeyedContainer(forKey: .implementations)
            while !implementationsContainer.isAtEnd {
                let decoder = try implementationsContainer.superDecoder()
                let implementationContainer = try decoder.container(keyedBy: CodingKeys.self)
                let variables = try implementationContainer.decodeIfPresent([String: Variable].self, forKey: .variables)
                elements.append(Self(decoder: FillingDecoder(
                    OverridingDecoder(decoder, overriding: abstractDecoder),
                    variables: variables?.compactMapValues(\.text) ?? [:],
                )))
            }
        }
        return elements
    }

    /// Returns the identity of the version.
    /// - Parameter source: Source of the content, for a version that states none.
    /// - Returns: The identity.
    /// - Throws: `DecodingError` when the version has no name.
    func uid(in source: String) throws -> UID {
        // {"name": "Dragonborn ({{color}})", "source": "XPHB", ...}
        let container = try decoder.container(keyedBy: CodingKeys.self)
        return try UID(
            container.decode(String.self, forKey: .name),
            source: container.decodeIfPresent(String.self, forKey: .source) ?? source,
        )
    }
}

/// Value of a variable of an abstract version.
private struct Variable {
    /// Text to fill placeholders with, or `nil` when the value is a list, which no text has a placeholder for.
    let text: String?
}

extension Variable: Decodable {
    init(from decoder: any Decoder) throws {
        // "Black", or ["acid"] for the damage resistances of Dragonborn (Chromatic).
        let container = try decoder.singleValueContainer()
        if (try? container.decode([String].self)) != nil {
            text = nil
        } else {
            text = try container.decode(String.self)
        }
    }
}
