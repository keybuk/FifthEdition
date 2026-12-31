//
//  VersionDecodable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Content whose versions decode along with it.
///
/// A container decodes an array of these with ``decodeCopiesAndVersions(_:forKey:configuration:)``, which has each
/// version take the properties it leaves out from the content it is a version of, before it makes its changes.
protocol VersionDecodable: CopyDecodable where PreservableProperty == PrintingProperty {
    /// Name of the content.
    var name: String { get set }

    /// Identifiers of the versions of the content.
    var versions: [Identifier] { get set }

    /// Content that this is a version of, or `nil` when it is not a version.
    var versionOf: Identifier? { get set }

    /// Removes a source from the others that the content comes from, and those that add to or reference it.
    /// - Parameter source: Source to remove.
    mutating func removeSource(_ source: String)
}

extension VersionDecodable {
    /// Decodes a version of other content.
    ///
    /// The version takes each property it leaves out from `parent`, including every property of ``PrintingProperty``
    /// unless it preserves only some, then makes its changes. It takes none of the parent's versions, nor the other
    /// sources that are its own source. It has fluff when the parent does, because that is about the version too.
    ///
    /// - Parameters:
    ///   - element: Version to decode.
    ///   - parent: Content that it is a version of.
    ///   - templates: Templates that the version applies, in order.
    /// - Throws: `DecodingError` when the data is not valid, or a change can't be made.
    private init(from element: VersionElement, of parent: Self, applying templates: [Template]) throws {
        // The keys of a copy are written beside those of the content.
        let copyContainer = try element.decoder.container(keyedBy: Copy<Self>.CodingKeys.self)
        let preserve: Set<PrintingProperty> = if copyContainer.contains(.preserve) {
            try Copy<Self>(from: element.decoder, of: parent.identifier).preserve
        } else {
            Set(PrintingProperty.allCases)
        }

        var base = parent
        try base.removeSource(element.uid(in: parent.source).source)
        try self.init(
            from: element.decoder,
            copying: base,
            preserving: preserve.union([.hasFluff, .hasFluffImages]).subtracting([.versions]),
            changes: copyContainer,
            applying: templates,
        )
        versionOf = parent.identifier
    }

    /// Decodes the versions of the content, once it is complete.
    /// - Parameters:
    ///   - decoder: Decoder of the content.
    ///   - templates: Templates that versions may apply, by identity.
    ///   - unresolved: Error to which the templates that are missing are added.
    /// - Returns: The versions in order, without those that apply a missing template.
    /// - Throws: `DecodingError` when a version is not valid, or it can't make a change.
    func decodeVersions(
        from decoder: any Decoder,
        templates: [UID: Template],
        unresolved: inout UnresolvedCopiesError,
    ) throws -> [Self] {
        try VersionElement.elements(from: decoder).compactMap { element -> Self? in
            // {"name": "Elf; Drow Lineage", "source": "XPHB", "_mod": {...}, "_preserve": {...}, "_templates": [...]}
            let copy = try Copy<Self>(from: element.decoder, of: identifier)
            let missingTemplates = copy.templates.filter { templates[$0] == nil }
            guard missingTemplates.isEmpty else {
                unresolved.templates.formUnion(missingTemplates)
                return nil
            }

            return try Self(from: element, of: self, applying: copy.templates.compactMap { templates[$0] })
        }
    }
}
