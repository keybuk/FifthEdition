//
//  Homebrew+Codable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 5/5/26.
//

import Foundation

extension Homebrew: Encodable {
    enum CodingKeys: String, CodingKey {
        case meta = "_meta"
        // TODO: _test.
        // TODO: $schema.
        // TODO: blocklist.
        case adventure
        // TODO: adventureData.
        case creature = "monster"
        // TODO: monsterFluff.
        // TODO: legendaryGroup.
        case book
        // TODO: bookData.
        // TODO: class, classFluff, subclass, subclassFluff, classFeature, subclassFeature.
        case spell
        // TODO: spellFluff.
        case action
        // TODO: item, itemGroup, baseitem, itemProperty, itemType, itemEntry, itemTypeAdditionalEntries, itemMastery,
        // magicvariant, linkedLootTables, itemFluff, background, backgroundFluff, charoption, charoptionFluff.
        case condition
        // TODO: conditionFluff.
        case disease
        // TODO: diseaseFluff.
        case status
        // TODO: statusFluff.
        // TODO: cult, boon, deity, encounter, feat, featFluff.
        case language
        // TODO: languageFluff, monsterfeatures, name, object, objectFluff, optionalfeature, optionalfeatureFluff,
        // psionic, race, subrace, raceFluff, recipe, recipeFluff, reward, rewardFluff.
        case table
        // TODO: trap, trapFluff, hazard, hazardFluff.
        case rule = "variantrule"
        // TODO: vehicle, vehicleUpgrade, vehicleFluff.
        case skill
        case sense
        // TODO: spellList, deck, card, citation, facility, facilityFluff, encounterShape.
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(meta, forKey: .meta)
        try container.encodeIfPresent(!adventure.isEmpty ? adventure : nil, forKey: .adventure)
        try container.encodeIfPresent(!creature.isEmpty ? creature : nil, forKey: .creature)
        try container.encodeIfPresent(!book.isEmpty ? book : nil, forKey: .book)
        try container.encodeIfPresent(!spell.isEmpty ? spell : nil, forKey: .spell)
        try container.encodeIfPresent(!action.isEmpty ? action : nil, forKey: .action)
        try container.encodeIfPresent(!condition.isEmpty ? condition : nil, forKey: .condition)
        try container.encodeIfPresent(!disease.isEmpty ? disease : nil, forKey: .disease)
        try container.encodeIfPresent(!status.isEmpty ? status : nil, forKey: .status)
        try container.encodeIfPresent(!language.isEmpty ? language : nil, forKey: .language)
        try container.encodeIfPresent(!table.isEmpty ? table : nil, forKey: .table)
        try container.encodeIfPresent(!rule.isEmpty ? rule : nil, forKey: .rule)
        try container.encodeIfPresent(!skill.isEmpty ? skill : nil, forKey: .skill)
        try container.encodeIfPresent(!sense.isEmpty ? sense : nil, forKey: .sense)
    }
}

extension Homebrew: CopyDecodableContainer {
    /// Decodes a container, resolving copies with parents from the container and the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied, or `nil` to leave out the copies whose parents
    ///     aren't in the container.
    /// - Throws: ``UnresolvedCopiesError`` when `configuration` is not `nil` and lacks a parent or template, and
    ///   `DecodingError` when the data is not valid, or a copy leads back to itself.
    init(from decoder: any Decoder, resolvingWith configuration: DecodingConfiguration?) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        meta = try container.decode(Meta.self, forKey: .meta)
        adventure = try container.decodeIfPresent([Adventure].self, forKey: .adventure) ?? []
        let creatures = try container.decodeCreatures(forKey: .creature, configuration: configuration?.creature)
        creature = creatures.creatures
        book = try container.decodeIfPresent([Book].self, forKey: .book) ?? []
        let spells = try container.decodeCopyElements(
            Spell.self,
            forKey: .spell,
            configuration: configuration?.spell,
        )
        spell = spells.elements.map(\.content)
        action = try container.decodeIfPresent([Action.Rules].self, forKey: .action) ?? []
        condition = try container.decodeIfPresent([Condition.Rules].self, forKey: .condition) ?? []
        disease = try container.decodeIfPresent([Disease.Rules].self, forKey: .disease) ?? []
        status = try container.decodeIfPresent([Status.Rules].self, forKey: .status) ?? []
        language = try container.decodeIfPresent([Language.Rules].self, forKey: .language) ?? []
        table = try container.decodeIfPresent([Table].self, forKey: .table) ?? []
        rule = try container.decodeIfPresent([Rule].self, forKey: .rule) ?? []
        skill = try container.decodeIfPresent([Skill.Rules].self, forKey: .skill) ?? []
        sense = try container.decodeIfPresent([Sense.Rules].self, forKey: .sense) ?? []

        // List everything that is missing at once, whatever kind it is.
        let unresolved = UnresolvedCopiesError(
            creatures.unresolved.uids.union(spells.unresolved.uids),
            templates: creatures.unresolved.templates,
        )
        if configuration != nil, unresolved != UnresolvedCopiesError() {
            throw unresolved
        }
    }
}

extension Homebrew.Meta: Codable {
    enum CodingKeys: String, CodingKey {
        case sources
        // TODO: spellSchools.
        // TODO: spellDistanceUnits.
        // TODO: optionalFeatureTypes.
        // TODO: featCategories.
        // TODO: psionicTypes.
        // TODO: currencyConversions.
        case added = "dateAdded"
        case lastModified = "dateLastModified"
        case lastModifiedHash = "_dateLastModifiedHash"
        case dependencies
        case includes
        case internalCopies
        // TODO: fonts.
        case isUnlisted = "unlisted"
        case status
        case edition
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        sources = try container.decode(Set<Source>.self, forKey: .sources)
        added = try Date(timeIntervalSince1970: container.decode(TimeInterval.self, forKey: .added))
        lastModified = try Date(timeIntervalSince1970: container.decode(TimeInterval.self, forKey: .lastModified))
        lastModifiedHash = try container.decodeIfPresent(String.self, forKey: .lastModifiedHash)
        dependencies = try container.decodeIfPresent([Entity: Set<String>].self, forKey: .dependencies) ?? [:]
        includes = try container.decodeIfPresent([Entity: Set<String>].self, forKey: .includes) ?? [:]
        internalCopies = try container.decodeIfPresent(Set<Entity>.self, forKey: .internalCopies) ?? []
        isUnlisted = try container.decodeIfPresent(Bool.self, forKey: .isUnlisted) ?? false
        status = try container.decodeIfPresent(Status.self, forKey: .status)
        edition = try container.decode(Edition.self, forKey: .edition)
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(sources, forKey: .sources)
        try container.encode(added.timeIntervalSince1970, forKey: .added)
        try container.encode(lastModified.timeIntervalSince1970, forKey: .lastModified)
        try container.encodeIfPresent(lastModifiedHash, forKey: .lastModifiedHash)
        try container.encodeIfPresent(!dependencies.isEmpty ? dependencies : nil, forKey: .dependencies)
        try container.encodeIfPresent(!includes.isEmpty ? includes : nil, forKey: .includes)
        try container.encodeIfPresent(!internalCopies.isEmpty ? internalCopies : nil, forKey: .internalCopies)
        try container.encodeIfPresent(isUnlisted ? true : nil, forKey: .isUnlisted)
        try container.encodeIfPresent(status, forKey: .status)
        try container.encode(edition, forKey: .edition)
    }
}

extension Homebrew.Meta.Source: Codable {
    enum CodingKeys: String, CodingKey {
        case source = "json"
        case abbreviation
        case color
        case colorNight
        case name = "full"
        case authors
        case convertedBy
        case released = "dateReleased"
        case version
        case url
        case isPartnered = "partnered"
        // TODO: targetSchema.
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        source = try container.decode(String.self, forKey: .source)
        abbreviation = try container.decode(String.self, forKey: .abbreviation)
        color = try container.decodeIfPresent(String.self, forKey: .color)
        colorNight = try container.decodeIfPresent(String.self, forKey: .colorNight)
        name = try container.decode(String.self, forKey: .name)
        authors = try container.decodeIfPresent([String].self, forKey: .authors) ?? []
        convertedBy = try container.decodeIfPresent([String].self, forKey: .convertedBy) ?? []
        released = try container.decodeIfPresent(Date.self, forKey: .released, configuration: .iso8601)
        version = try container.decode(String.self, forKey: .version)
        url = try container.decodeIfPresent(URL.self, forKey: .url)
        isPartnered = try container.decodeIfPresent(Bool.self, forKey: .isPartnered) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(source, forKey: .source)
        try container.encode(abbreviation, forKey: .abbreviation)
        try container.encodeIfPresent(color, forKey: .color)
        try container.encodeIfPresent(colorNight, forKey: .colorNight)
        try container.encode(name, forKey: .name)
        try container.encodeIfPresent(!authors.isEmpty ? authors : nil, forKey: .authors)
        try container.encodeIfPresent(!convertedBy.isEmpty ? convertedBy : nil, forKey: .convertedBy)
        try container.encodeIfPresent(released, forKey: .released, configuration: .iso8601)
        try container.encode(version, forKey: .version)
        try container.encodeIfPresent(url, forKey: .url)
        try container.encodeIfPresent(isPartnered ? true : nil, forKey: .isPartnered)
    }
}
