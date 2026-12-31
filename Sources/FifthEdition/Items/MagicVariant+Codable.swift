//
//  MagicVariant+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension MagicVariant: Codable {
    enum CodingKeys: String, CaseIterable, CodingKey {
        case name
        case source
        case referenceSources
        case edition
        case type
        case requirements = "requires"
        case exclusions = "excludes"
        case isAmmunition = "ammo"
        case entries
        case inherited = "inherits"
        case hasFluff
        case hasFluffImages
        case customProperties
        case copy = "_copy"

        /// Added by FifthEdition, and not part of the schema.
        case copyOf = "_copyOf"
        case isEditionInferred = "_isEditionInferred"

        // Copies change what an item gets by the path of its key.
        case inheritedEntries = "inherits.entries"
        case inheritedNamePrefix = "inherits.namePrefix"
        case inheritedNameSuffix = "inherits.nameSuffix"
        case inheritedPage = "inherits.page"
        case inheritedRarity = "inherits.rarity"
        case inheritedSource = "inherits.source"
        case inheritedAddedProperties = "inherits.propertyAdd"
        case inheritedDamageResistances = "inherits.resist"
        case inheritedClassFeatures = "inherits.classFeatures"
        case inheritedLootTables = "inherits.lootTables"
        case inheritedSRD52 = "inherits.srd52"
        case inheritedBasicRules2024 = "inherits.basicRules2024"
    }

    /// Coding keys of what an item gets that an item itself doesn't have.
    enum InheritedCodingKeys: String, CodingKey {
        case namePrefix
        case nameSuffix
        case nameRemoved = "nameRemove"
        case costChange = "valueExpression"
        case weightChange = "weightExpression"
        case isBarding = "barding"
        case addedProperties = "propertyAdd"
        case stealth
        case strength
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        let name = try container.decode(String.self, forKey: .name)
        type = try container.decodeIfPresent(Sourced<ItemType>.self, forKey: .type)
        requirements = try container.decodeIfPresent([Requirement].self, forKey: .requirements) ?? []
        exclusions = try container.decodeIfPresent(Requirement.self, forKey: .exclusions)?.parts ?? []
        isAmmunition = try container.decodeIfPresent(Bool.self, forKey: .isAmmunition) ?? false
        entries = try container.decodeIfPresent([Entry].self, forKey: .entries) ?? []
        customProperties = try container.decodeIfPresent(
            [String: CustomProperty].self,
            forKey: .customProperties,
        ) ?? [:]
        copyOf = try container.decodeIfPresent(UID.self, forKey: .copyOf)

        // A copy has only a source, and takes the rest from its parent.
        guard container.contains(.inherited) else {
            inherited = try Item(name: name, source: container.decode(String.self, forKey: .source))
            inherited._edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
            inherited.isEditionInferred = try container.decodeIfPresent(Bool.self, forKey: .isEditionInferred) ?? false
            inherited.hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
            inherited.hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false
            return
        }

        let inheritedDecoder = try container.superDecoder(forKey: .inherited)
        inherited = try Item(from: inheritedDecoder, name: name)
        inherited.referenceSources = try container.decodeIfPresent(Set<String>.self, forKey: .referenceSources) ?? []
        inherited._edition = try container.decodeIfPresent(Edition.self, forKey: .edition)
        inherited.isEditionInferred = try container.decodeIfPresent(Bool.self, forKey: .isEditionInferred) ?? false
        inherited.hasFluff = try container.decodeIfPresent(Bool.self, forKey: .hasFluff) ?? false
        inherited.hasFluffImages = try container.decodeIfPresent(Bool.self, forKey: .hasFluffImages) ?? false

        let inheritedContainer = try inheritedDecoder.container(keyedBy: InheritedCodingKeys.self)
        namePrefix = try inheritedContainer.decodeIfPresent(String.self, forKey: .namePrefix)
        nameSuffix = try inheritedContainer.decodeIfPresent(String.self, forKey: .nameSuffix)
        nameRemoved = try inheritedContainer.decodeIfPresent(String.self, forKey: .nameRemoved)
        costChange = try inheritedContainer.decodeAmountChange(forKey: .costChange, property: "value")
        weightChange = try inheritedContainer.decodeAmountChange(forKey: .weightChange, property: "weight")
        isBarding = try inheritedContainer.decodeIfPresent(Bool.self, forKey: .isBarding) ?? false
        addedProperties = try inheritedContainer.decodeIfPresent(
            Set<Sourced<ItemProperty>>.self,
            forKey: .addedProperties,
        ) ?? []
        // {"stealth": false, "strength": null}
        removesStealthDisadvantage = try inheritedContainer.decodeIfPresent(Bool.self, forKey: .stealth) == false
        removesStrengthRequirement = try inheritedContainer.contains(.strength)
            && inheritedContainer.decodeNil(forKey: .strength)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(
            !inherited.referenceSources.isEmpty ? inherited.referenceSources : nil,
            forKey: .referenceSources,
        )
        try container.encodeIfPresent(inherited._edition, forKey: .edition)
        try container.encodeIfPresent(type, forKey: .type)
        try container.encode(requirements, forKey: .requirements)
        if !exclusions.isEmpty {
            // Each has a key of its own, so together they are one object.
            let exclusionsEncoder = container.superEncoder(forKey: .exclusions)
            for exclusion in exclusions {
                try exclusion.encode(to: exclusionsEncoder)
            }
        }
        try container.encodeIfPresent(isAmmunition ? true : nil, forKey: .isAmmunition)
        try container.encodeIfPresent(!entries.isEmpty ? entries : nil, forKey: .entries)
        try container.encodeIfPresent(inherited.hasFluff ? true : nil, forKey: .hasFluff)
        try container.encodeIfPresent(inherited.hasFluffImages ? true : nil, forKey: .hasFluffImages)
        try container.encodeIfPresent(!customProperties.isEmpty ? customProperties : nil, forKey: .customProperties)

        // Leave out what was encoded above.
        var item = inherited
        item.referenceSources = []
        item._edition = nil
        item.isEditionInferred = false
        item.hasFluff = false
        item.hasFluffImages = false
        let inheritedEncoder = container.superEncoder(forKey: .inherited)
        try item.encodeProperties(to: inheritedEncoder)

        var inheritedContainer = inheritedEncoder.container(keyedBy: InheritedCodingKeys.self)
        try inheritedContainer.encodeIfPresent(namePrefix, forKey: .namePrefix)
        try inheritedContainer.encodeIfPresent(nameSuffix, forKey: .nameSuffix)
        try inheritedContainer.encodeIfPresent(nameRemoved, forKey: .nameRemoved)
        try inheritedContainer.encodeIfPresent(costChange?.string(property: "value"), forKey: .costChange)
        try inheritedContainer.encodeIfPresent(weightChange?.string(property: "weight"), forKey: .weightChange)
        try inheritedContainer.encodeIfPresent(isBarding ? true : nil, forKey: .isBarding)
        try inheritedContainer.encodeIfPresent(
            !addedProperties.isEmpty ? addedProperties : nil,
            forKey: .addedProperties,
        )
        try inheritedContainer.encodeIfPresent(removesStealthDisadvantage ? false : nil, forKey: .stealth)
        if removesStrengthRequirement {
            try inheritedContainer.encodeNil(forKey: .strength)
        }
        try container.encodeIfPresent(copyOf, forKey: .copyOf, configuration: .object)
        try container.encodeIfPresent(isEditionInferred ? true : nil, forKey: .isEditionInferred)
    }
}

private extension KeyedDecodingContainer<MagicVariant.InheritedCodingKeys> {
    /// Decodes a change to an amount.
    /// - Parameters:
    ///   - key: Key of the change.
    ///   - property: Name of the property of the item that it changes.
    /// - Returns: The change, or `nil` when the key is missing.
    /// - Throws: `DecodingError` when the change isn't one that is known.
    func decodeAmountChange(forKey key: Key, property: String) throws -> MagicVariant.AmountChange? {
        guard let string = try decodeIfPresent(String.self, forKey: key) else { return nil }
        guard let change = MagicVariant.AmountChange(string: string, property: property) else {
            throw DecodingError.dataCorruptedError(
                forKey: key,
                in: self,
                debugDescription: "Unknown change to an amount: \(string)",
            )
        }
        return change
    }
}

private extension MagicVariant.Requirement {
    /// Requirements for each thing that this one gives, which an item meets by being any of them.
    var parts: [Self] {
        [
            names.isEmpty ? nil : Self(names: names),
            source.map { Self(source: $0) },
            type.map { Self(type: $0) },
            weaponCategory.map { Self(weaponCategory: $0) },
            properties.isEmpty ? nil : Self(properties: properties),
            damageType.map { Self(damageType: $0) },
            focusType.map { Self(focusType: $0) },
        ].compactMap(\.self)
            + Item.Kind.allCases.filter(kinds.contains).map { Self(kinds: [$0]) }
            + customProperties.sorted { $0.key < $1.key }.map { Self(customProperties: [$0.key: $0.value]) }
    }
}
