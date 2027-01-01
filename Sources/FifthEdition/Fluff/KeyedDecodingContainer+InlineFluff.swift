//
//  KeyedDecodingContainer+InlineFluff.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/31/26.
//

extension KeyedDecodingContainer {
    /// Decodes the fluff that the content of an array holds itself, and adds it to the fluff of the container.
    ///
    /// The content, and any version of it, then says that it has the fluff.
    ///
    /// - Parameters:
    ///   - key: Key of the array of content.
    ///   - contents: Content decoded from the array. Fluff of any that was left out is ignored.
    ///   - fluff: Fluff decoded from the container, which that of the content may refer to, and is added to.
    ///   - configuration: Configuration that holds the fluff from other files.
    ///   - unresolved: Error to which the fluff that is missing is added.
    /// - Throws: `DecodingError` when the data is not valid.
    func decodeInlineFluff<Content: CopyResolvable & FluffProviding>(
        forKey key: Key,
        contents: inout [Content],
        fluff: inout [Fluff<Content>],
        configuration: CopyDecodingConfiguration<Fluff<Content>>,
        unresolved: inout UnresolvedCopiesError,
    ) throws {
        guard contains(key) else { return }

        var container = try nestedUnkeyedContainer(forKey: key)
        var inlineFluff: [Content.Identifier: InlineFluff] = [:]
        while !container.isAtEnd {
            let decoder = try container.superDecoder()
            let identifier = try Content.decodeIdentifier(from: decoder)
            let contentContainer = try decoder.container(keyedBy: InlineFluffCodingKeys.self)
            inlineFluff[identifier] = try contentContainer.decodeIfPresent(
                InlineFluff.self,
                forKey: .fluff,
                configuration: Content.fluffEntity,
            )
        }
        guard !inlineFluff.isEmpty else { return }

        // Fluff in the same file is used before that from others, as the parent of a copy is.
        let heldFluff = fluff.reduce(into: configuration.parents) { $0[$1.identifier] = $1 }
        var contentFluff: [FluffIdentifier: Fluff<Content>] = [:]
        for content in contents {
            guard let inlineFluff = inlineFluff[content.identifier], let identifier = content.fluffIdentifiers.first
            else { continue }

            let missing = [inlineFluff.replacement, inlineFluff.addition].compactMap(\.self)
                .filter { heldFluff[$0] == nil }
            guard missing.isEmpty else {
                unresolved.parents[Content.fluffEntity, default: []].formUnion(missing.map(\.uid))
                continue
            }

            // Fluff that says nothing is left out.
            let resolvedFluff = Fluff(inlineFluff, for: content, identifiedBy: identifier, from: heldFluff)
            guard !resolvedFluff.entries.isEmpty || !resolvedFluff.images.isEmpty else { continue }

            contentFluff[identifier] = resolvedFluff
            fluff.append(resolvedFluff)
        }

        // A version has the fluff of the content that it is a version of.
        for index in contents.indices {
            let found = contents[index].fluffIdentifiers.compactMap { contentFluff[$0] }
            contents[index].hasFluff = contents[index].hasFluff || found.contains { !$0.entries.isEmpty }
            contents[index].hasFluffImages = contents[index].hasFluffImages || found.contains { !$0.images.isEmpty }
        }
    }
}

/// Coding key that content holds its own fluff under.
private enum InlineFluffCodingKeys: String, CodingKey {
    case fluff
}

private extension Fluff {
    /// Creates fluff from that which content holds itself.
    /// - Parameters:
    ///   - inlineFluff: Fluff that the content holds.
    ///   - content: Content that the fluff is about.
    ///   - identifier: Identifier to find the fluff by.
    ///   - heldFluff: Fluff that the content may refer to, by its identifier.
    init(
        _ inlineFluff: InlineFluff,
        for content: Content,
        identifiedBy identifier: FluffIdentifier,
        from heldFluff: [FluffIdentifier: Self],
    ) {
        // Fluff used in place of that of the content replaces only what it has.
        var entries = inlineFluff.entries
        var images = inlineFluff.images
        var preservesName = false
        if let replacement = inlineFluff.replacement, let replacement = heldFluff[replacement] {
            if !replacement.entries.isEmpty {
                entries = replacement.entries
            }
            if !replacement.images.isEmpty {
                images = replacement.images
            }
            preservesName = replacement.preservesName
        }
        if let addition = inlineFluff.addition, let addition = heldFluff[addition] {
            entries += addition.entries
            images += addition.images
        }

        // Only content that belongs to other content, such as a subclass, has a short name.
        let hasShortName = identifier.parent != nil
        let name = if hasShortName { content.name } else { identifier.name }
        let shortName: String? = if hasShortName { identifier.name } else { nil }
        self.init(
            name: name,
            shortName: shortName,
            source: identifier.source,
            copyOf: inlineFluff.replacement,
            parent: identifier.parent,
            entries: entries,
            preservesName: preservesName,
            images: images,
        )
    }
}
