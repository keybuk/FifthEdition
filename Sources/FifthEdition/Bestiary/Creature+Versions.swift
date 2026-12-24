//
//  Creature+Versions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature {
    /// Decodes the versions of a creature, each as a version of this creature.
    ///
    /// ``Bestiary`` calls this once the creature is complete, after its own copy, templates and changes.
    ///
    /// - Parameter decoder: Decoder of the creature.
    /// - Returns: The versions, in order.
    /// - Throws: `DecodingError` when a version is not valid, or it can't make a change.
    func decodeVersions(from decoder: any Decoder) throws -> [Creature] {
        try VersionElement.elements(from: decoder).map { try Creature(from: $0, versionOf: self) }
    }

    /// Decodes a version of a creature.
    ///
    /// The version takes each property it leaves out from `parent`, including every property of
    /// ``PreservableProperty`` unless it preserves only some, then makes its changes. It takes none of the parent's
    /// versions, token or fluff flags, nor the other sources that are its own source.
    ///
    /// - Parameters:
    ///   - element: Version to decode.
    ///   - parent: Creature that the version is a version of.
    /// - Throws: `DecodingError` when the data is not valid, the version applies templates, or it can't make a change.
    init(from element: VersionElement, versionOf parent: Creature) throws {
        try self.init(from: element.decoder)
        name = element.filling(name)

        // A version's _mod, _preserve and _templates are those of a copy, written beside its other keys.
        let container = try element.decoder.container(keyedBy: CodingKeys.self)
        let copyContainer = try element.decoder.container(keyedBy: Copy<Creature>.CodingKeys.self)
        let copy = try Copy<Creature>(from: element.decoder)
        guard copy.templates.isEmpty else {
            throw DecodingError.dataCorruptedError(forKey: .templates,
                                                   in: copyContainer,
                                                   debugDescription: "Version cannot apply templates")
        }

        let preserve = copyContainer.contains(.preserve) ? copy.preserve : Set(PreservableProperty.allCases)
        var base = parent.copy(name: name, source: source, preserving: preserve, replacing: [])
        base.versions = []
        base.hasToken = false
        base.hasFluff = false
        base.hasFluffImages = false
        base.otherSources = base.otherSources.filter { $0.source != source }
        base.additionalSources = base.additionalSources.filter { $0.source != source }
        base.referenceSources = base.referenceSources.filter { $0 != source }
        for key in CodingKeys.allCases where !container.contains(key) {
            inherit(key, from: base)
        }
        versionOf = parent.uid

        // Then makes its changes, with the placeholders in the items they add filled.
        var change = try copyContainer.decodeIfPresent(Change.self, forKey: .change) ?? Change()
        do {
            for textChange in try element.textChanges() {
                change = try change.applying(textChange)
            }
            try apply(change)
        } catch {
            throw DecodingError.dataCorruptedError(forKey: .change,
                                                   in: copyContainer,
                                                   debugDescription: "Cannot make change: \(error)")
        }
    }
}

extension Creature {
    /// Makes the stat blocks of the creature's variants that have a ``Variant/version``.
    ///
    /// Each is a version of the complete creature, named for the variant's version or the variant, without its
    /// versions, variants, token or fluff flags, nor the other sources that are its own source. The variant is added
    /// to it as the version says: whole, as one item named after the variant, or as one item for each named entry
    /// that has entries of its own. ``Bestiary`` adds these after the creature's other ``versions``.
    ///
    /// - Returns: The stat blocks, in the order of the variants.
    /// - Throws: ``CopyError`` when a variant can't be added.
    func variantVersions() throws(CopyError) -> [Creature] {
        // 5etools also makes these after the versions in _versions.
        var versions: [Creature] = []
        for variant in variants {
            guard let version = variant.version else {
                continue
            }

            var creature = self
            creature.name = version.name ?? variant.name
            creature.source = version.source ?? variant.source ?? source
            creature.copyOf = nil
            creature.versionOf = uid
            creature.versions = []
            creature.variants = []
            creature.hasToken = false
            creature.hasFluff = false
            creature.hasFluffImages = false
            creature.otherSources = otherSources.filter { $0.source != creature.source }
            creature.additionalSources = additionalSources.filter { $0.source != creature.source }
            creature.referenceSources = referenceSources.filter { $0 != creature.source }

            // The variant becomes one item, or each named entry with entries of its own becomes one.
            let items: [(name: String, entries: [Entry])] = switch version.adds {
            case .variant:
                [(variant.name, variant.entries)]
            case .namedEntries:
                variant.entries.compactMap { entry in
                    if case let .entries(entries) = entry, let name = entries.name, !entries.entries.isEmpty {
                        (name, entries.entries)
                    } else {
                        nil
                    }
                }
            }

            let change = switch version.adds {
            case .namedEntries(.action), .variant(.action):
                Change(action: [.append(items.map { Action($0.name, entries: $0.entries) })])
            case .namedEntries(.bonus), .variant(.bonus):
                Change(bonus: [.append(items.map { Action($0.name, entries: $0.entries) })])
            case .namedEntries(.trait), .variant(.trait):
                Change(trait: [.append(items.map { Trait($0.name, entries: $0.entries) })])
            }
            try creature.apply(change)
            versions.append(creature)
        }
        return versions
    }
}
