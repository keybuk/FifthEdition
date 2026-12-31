//
//  CreatureTemplates+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation

extension CreatureTemplates {
    enum CodingKeys: String, CodingKey {
        case templates = "monsterTemplate"
        case legendaryGroupTemplates = "legendaryGroupTemplate"
        case meta = "_meta"
    }
}

extension CreatureTemplates: Encodable {
    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encodeIfPresent(meta, forKey: .meta)
        try container.encode(templates, forKey: .templates)
        try container.encodeIfPresent(
            !legendaryGroupTemplates.isEmpty ? legendaryGroupTemplates : nil,
            forKey: .legendaryGroupTemplates,
        )
    }
}

extension CreatureTemplates: DecodableWithConfiguration {
    /// Decodes a collection of templates, resolving the templates that copy others.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Edition of each source, for the templates that don't say which it is for.
    /// - Throws: `DecodingError` when the data is not valid, a template copies one that the collection doesn't hold,
    ///   or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: SourceEditions) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decodeIfPresent(Meta.self, forKey: .meta)
        legendaryGroupTemplates = try container.decodeContentsIfPresent(
            LegendaryGroupTemplate.self,
            forKey: .legendaryGroupTemplates,
            editions: configuration,
        )

        // Read each template's identity and parent first, keeping its decoder to decode it once its parent is known.
        var elements: [TemplateElement] = []
        if container.contains(.templates) {
            var templateContainer = try container.nestedUnkeyedContainer(forKey: .templates)
            while !templateContainer.isAtEnd {
                let decoder = try templateContainer.superDecoder()
                try elements.append(TemplateElement(decoder: decoder))
            }
        }

        var resolver = TemplateResolver(elements: elements)
        templates = try elements.indices.map { index in
            try resolver.template(at: index).inferringEdition(from: configuration)
        }
    }
}

private struct TemplateElement {
    /// Coding keys read before the template is decoded.
    enum CodingKeys: String, CodingKey {
        case name
        case source
        case copy = "_copy"
    }

    /// Instructions for copying the template's parent, when it is a copy.
    var copy: Copy<CreatureTemplate>?

    /// Decoder for the template.
    var decoder: any Decoder

    /// Identity of the template.
    var uid: UID

    /// Reads the identity and parent of a template.
    /// - Parameter decoder: Decoder for the template.
    /// - Throws: `DecodingError` when the template has no name or source, or its ``Copy`` is not valid.
    init(decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        uid = try UID(
            container.decode(String.self, forKey: .name),
            source: container.decode(String.self, forKey: .source),
        )
        copy = try container.decodeIfPresent(Copy<CreatureTemplate>.self, forKey: .copy)
        self.decoder = decoder
    }
}

private struct TemplateResolver {
    /// Templates decoded so far, by index.
    private var decoded: [Int: CreatureTemplate] = [:]

    /// Indexes of the templates being decoded, to find a copy that leads back to itself.
    private var decoding: Set<Int> = []

    /// Templates of the collection, read as far as their identity and parent.
    let elements: [TemplateElement]

    /// Index of the first template of the collection with each identity.
    let indexes: [UID: Int]

    /// Creates a resolver for the templates of a collection.
    /// - Parameter elements: Templates of the collection.
    init(elements: [TemplateElement]) {
        self.elements = elements
        indexes = elements.indices.reversed().reduce(into: [:]) { $0[elements[$1].uid] = $1 }
    }

    /// Returns the template at an index, decoding its parent first when it is a copy.
    /// - Parameter index: Index of the template in the collection.
    /// - Returns: The template.
    /// - Throws: `DecodingError` when the data is not valid, the parent is not in the collection, or a copy leads
    ///   back to itself.
    mutating func template(at index: Int) throws -> CreatureTemplate {
        if let template = decoded[index] {
            return template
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

        var parent: CreatureTemplate?
        if let copy = element.copy {
            guard let parentIndex = indexes[copy.identifier] else {
                throw DecodingError.dataCorrupted(DecodingError.Context(
                    codingPath: element.decoder.codingPath,
                    debugDescription: "Parent \(copy.identifier.string) of \(element.uid.string) not found",
                ))
            }
            parent = try template(at: parentIndex)
        }

        let template = try CreatureTemplate(from: element.decoder, parent: parent)
        decoded[index] = template
        return template
    }
}
