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
        case adventures = "adventure"
        case adventureEntries = "adventureData"
        case creatures = "monster"
        // TODO: monsterFluff.
        case legendaryGroups = "legendaryGroup"
        case books = "book"
        case bookEntries = "bookData"
        case classes = "class"
        // TODO: classFluff.
        case subclasses = "subclass"
        // TODO: subclassFluff.
        case classFeatures = "classFeature"
        case subclassFeatures = "subclassFeature"
        case spells = "spell"
        // TODO: spellFluff.
        case actions = "action"
        case items = "item"
        case itemGroups = "itemGroup"
        case baseItems = "baseitem"
        case itemProperties = "itemProperty"
        case itemTypes = "itemType"
        case itemEntries = "itemEntry"
        case itemTypeAdditions = "itemTypeAdditionalEntries"
        case itemMasteries = "itemMastery"
        case magicVariants = "magicvariant"
        case linkedLootTables
        // TODO: itemFluff.
        case backgrounds = "background"
        // TODO: backgroundFluff.
        case characterOptions = "charoption"
        // TODO: charoptionFluff.
        case conditions = "condition"
        // TODO: conditionFluff.
        case diseases = "disease"
        // TODO: diseaseFluff.
        case statuses = "status"
        // TODO: statusFluff.
        case cults = "cult"
        case boons = "boon"
        case deities = "deity"
        case encounterTableGroups = "encounter"
        case feats = "feat"
        // TODO: featFluff.
        case languages = "language"
        // TODO: languageFluff, monsterfeatures.
        case nameTableGroups = "name"
        case objects = "object"
        // TODO: objectFluff.
        case optionalFeatures = "optionalfeature"
        // TODO: optionalfeatureFluff.
        case psionics = "psionic"
        case species = "race"
        case subspecies = "subrace"
        // TODO: raceFluff.
        case recipes = "recipe"
        // TODO: recipeFluff.
        case rewards = "reward"
        // TODO: rewardFluff.
        case tables = "table"
        case traps = "trap"
        // TODO: trapFluff.
        case hazards = "hazard"
        // TODO: hazardFluff.
        case rules = "variantrule"
        case vehicles = "vehicle"
        case vehicleUpgrades = "vehicleUpgrade"
        // TODO: vehicleFluff.
        case skills = "skill"
        case senses = "sense"
        // TODO: spellList.
        case decks = "deck"
        case cards = "card"
        // TODO: citation.
        case facilities = "facility"
        // TODO: facilityFluff, encounterShape.
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(meta, forKey: .meta)
        try container.encodeIfPresent(!adventures.isEmpty ? adventures : nil, forKey: .adventures)
        try container.encodeText(of: adventures, forKey: .adventureEntries)
        try container.encodeIfPresent(!creatures.isEmpty ? creatures : nil, forKey: .creatures)
        try container.encodeIfPresent(!legendaryGroups.isEmpty ? legendaryGroups : nil, forKey: .legendaryGroups)
        try container.encodeIfPresent(!books.isEmpty ? books : nil, forKey: .books)
        try container.encodeText(of: books, forKey: .bookEntries)
        try container.encodeIfPresent(!classes.isEmpty ? classes : nil, forKey: .classes)
        try container.encodeIfPresent(!subclasses.isEmpty ? subclasses : nil, forKey: .subclasses)
        try container.encodeIfPresent(!classFeatures.isEmpty ? classFeatures : nil, forKey: .classFeatures)
        try container.encodeIfPresent(!subclassFeatures.isEmpty ? subclassFeatures : nil, forKey: .subclassFeatures)
        try container.encodeSpells(spells, sources: spellSources, forKey: .spells)
        try container.encodeIfPresent(!actions.isEmpty ? actions : nil, forKey: .actions)
        try container.encodeIfPresent(!items.isEmpty ? items : nil, forKey: .items)
        try container.encodeIfPresent(!itemGroups.isEmpty ? itemGroups : nil, forKey: .itemGroups)
        try container.encodeIfPresent(!baseItems.isEmpty ? baseItems : nil, forKey: .baseItems)
        try container.encodeIfPresent(!itemProperties.isEmpty ? itemProperties : nil, forKey: .itemProperties)
        try container.encodeIfPresent(!itemTypes.isEmpty ? itemTypes : nil, forKey: .itemTypes)
        try container.encodeIfPresent(!itemEntries.isEmpty ? itemEntries : nil, forKey: .itemEntries)
        try container.encodeIfPresent(!itemTypeAdditions.isEmpty ? itemTypeAdditions : nil, forKey: .itemTypeAdditions)
        try container.encodeIfPresent(!itemMasteries.isEmpty ? itemMasteries : nil, forKey: .itemMasteries)
        try container.encodeIfPresent(!magicVariants.isEmpty ? magicVariants : nil, forKey: .magicVariants)
        try container.encodeLootTables(linkedLootTables, forKey: .linkedLootTables)
        try container.encodeIfPresent(!backgrounds.isEmpty ? backgrounds : nil, forKey: .backgrounds)
        try container.encodeIfPresent(!characterOptions.isEmpty ? characterOptions : nil, forKey: .characterOptions)
        try container.encodeIfPresent(!conditions.isEmpty ? conditions : nil, forKey: .conditions)
        try container.encodeIfPresent(!diseases.isEmpty ? diseases : nil, forKey: .diseases)
        try container.encodeIfPresent(!statuses.isEmpty ? statuses : nil, forKey: .statuses)
        try container.encodeIfPresent(!cults.isEmpty ? cults : nil, forKey: .cults)
        try container.encodeIfPresent(!boons.isEmpty ? boons : nil, forKey: .boons)
        try container.encodeIfPresent(!deities.isEmpty ? deities : nil, forKey: .deities)
        try container.encodeIfPresent(
            !encounterTableGroups.isEmpty ? encounterTableGroups : nil,
            forKey: .encounterTableGroups,
        )
        try container.encodeIfPresent(!feats.isEmpty ? feats : nil, forKey: .feats)
        try container.encodeIfPresent(!languages.isEmpty ? languages : nil, forKey: .languages)
        try container.encodeIfPresent(!nameTableGroups.isEmpty ? nameTableGroups : nil, forKey: .nameTableGroups)
        try container.encodeIfPresent(!objects.isEmpty ? objects : nil, forKey: .objects)
        try container.encodeIfPresent(!optionalFeatures.isEmpty ? optionalFeatures : nil, forKey: .optionalFeatures)
        try container.encodeIfPresent(!psionics.isEmpty ? psionics : nil, forKey: .psionics)
        try container.encodeIfPresent(!species.isEmpty ? species : nil, forKey: .species)
        try container.encodeIfPresent(!subspecies.isEmpty ? subspecies : nil, forKey: .subspecies)
        try container.encodeIfPresent(!recipes.isEmpty ? recipes : nil, forKey: .recipes)
        try container.encodeIfPresent(!rewards.isEmpty ? rewards : nil, forKey: .rewards)
        try container.encodeIfPresent(!tables.isEmpty ? tables : nil, forKey: .tables)
        try container.encodeIfPresent(!traps.isEmpty ? traps : nil, forKey: .traps)
        try container.encodeIfPresent(!hazards.isEmpty ? hazards : nil, forKey: .hazards)
        try container.encodeIfPresent(!rules.isEmpty ? rules : nil, forKey: .rules)
        try container.encodeIfPresent(!vehicles.isEmpty ? vehicles : nil, forKey: .vehicles)
        try container.encodeIfPresent(!vehicleUpgrades.isEmpty ? vehicleUpgrades : nil, forKey: .vehicleUpgrades)
        try container.encodeIfPresent(!skills.isEmpty ? skills : nil, forKey: .skills)
        try container.encodeIfPresent(!senses.isEmpty ? senses : nil, forKey: .senses)
        try container.encodeIfPresent(!decks.isEmpty ? decks : nil, forKey: .decks)
        try container.encodeIfPresent(!cards.isEmpty ? cards : nil, forKey: .cards)
        try container.encodeIfPresent(!facilities.isEmpty ? facilities : nil, forKey: .facilities)
    }
}

extension Homebrew: DecodableWithConfiguration {
    /// Decodes homebrew, resolving every copy with parents from the homebrew or the configuration.
    /// - Parameters:
    ///   - decoder: Decoder to read data from.
    ///   - configuration: Content from other files that may be copied.
    /// - Throws: ``UnresolvedCopiesError`` when neither the homebrew nor the configuration holds a parent or template,
    ///   and `DecodingError` when the data is not valid, or a copy leads back to itself.
    public init(from decoder: any Decoder, configuration: DecodingConfiguration) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)

        // List everything that is missing at once, whatever kind it is.
        var unresolved = UnresolvedCopiesError()
        meta = try container.decode(Meta.self, forKey: .meta)

        // A version may be from a source that the homebrew doesn't list, such as a book, but is still for its edition.
        let editions = SourceEditions(default: meta.edition)

        adventures = try container.decodeText(
            forKey: .adventureEntries,
            of: container.decodeIfPresent([Adventure].self, forKey: .adventures) ?? [],
        )
        let creatures = try container.decodeCreatures(
            forKey: .creatures,
            configuration: configuration.creatures.creatures,
        )
        self.creatures = creatures.creatures.inferringEditions(from: editions)
        unresolved.formUnion(creatures.unresolved)
        legendaryGroups = try container.decodeCopiesAndVersions(
            LegendaryGroup.self,
            forKey: .legendaryGroups,
            configuration: configuration.legendaryGroups,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        books = try container.decodeText(
            forKey: .bookEntries,
            of: container.decodeIfPresent([Book].self, forKey: .books) ?? [],
        )
        classes = try container.decodeCopiesAndVersions(
            CharacterClass.self,
            forKey: .classes,
            configuration: configuration.classes.classes,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        subclasses = try container.decodeCopiesAndVersions(
            Subclass.self,
            forKey: .subclasses,
            configuration: configuration.classes.subclasses,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        classFeatures = try container.decodeCopies(
            ClassFeature.self,
            forKey: .classFeatures,
            configuration: configuration.classes.classFeatures,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        subclassFeatures = try container.decodeCopies(
            SubclassFeature.self,
            forKey: .subclassFeatures,
            configuration: configuration.classes.subclassFeatures,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        spells = try container.decodeCopies(
            Spell.self,
            forKey: .spells,
            configuration: configuration.spells.spells,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        spellSources = try container.decodeSpellSources(forKey: .spells)
        actions = try container.decodeContentsIfPresent(Action.Rules.self, forKey: .actions, editions: editions)
        items = try container.decodeCopies(
            Item.self,
            forKey: .items,
            configuration: configuration.items.items,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        itemGroups = try container.decodeCopies(
            Item.self,
            forKey: .itemGroups,
            entity: .itemGroup,
            configuration: configuration.items.groups,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        baseItems = try container.decodeCopies(
            Item.self,
            forKey: .baseItems,
            entity: .baseItem,
            configuration: configuration.baseItems,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        itemProperties = try container.decodeContentsIfPresent(
            ItemProperty.Rules.self,
            forKey: .itemProperties,
            editions: editions,
        )
        itemTypes = try container.decodeItemTypes(forKey: .itemTypes, editions: editions)
        itemEntries = try container.decodeContentsIfPresent(ItemEntry.self, forKey: .itemEntries, editions: editions)
        itemTypeAdditions = try container.decodeContentsIfPresent(
            ItemType.AdditionalRules.self,
            forKey: .itemTypeAdditions,
            editions: editions,
        )
        itemMasteries = try container.decodeContentsIfPresent(
            ItemMastery.Rules.self,
            forKey: .itemMasteries,
            editions: editions,
        )
        magicVariants = try container.decodeCopies(
            MagicVariant.self,
            forKey: .magicVariants,
            configuration: configuration.magicVariants,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        linkedLootTables = try container.decodeLootTables(forKey: .linkedLootTables)
        backgrounds = try container.decodeCopies(
            Background.self,
            forKey: .backgrounds,
            configuration: configuration.backgrounds.backgrounds,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        characterOptions = try container.decodeContentsIfPresent(
            CharacterOption.self,
            forKey: .characterOptions,
            editions: editions,
        )
        conditions = try container.decodeContentsIfPresent(
            Condition.Rules.self,
            forKey: .conditions,
            editions: editions,
        )
        diseases = try container.decodeContentsIfPresent(Disease.Rules.self, forKey: .diseases, editions: editions)
        statuses = try container.decodeContentsIfPresent(Status.Rules.self, forKey: .statuses, editions: editions)
        cults = try container.decodeCopies(
            Cult.self,
            forKey: .cults,
            configuration: configuration.cultsAndBoons.cults,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        boons = try container.decodeCopies(
            Boon.self,
            forKey: .boons,
            configuration: configuration.cultsAndBoons.boons,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        deities = try container.decodeCopies(
            Deity.self,
            forKey: .deities,
            configuration: configuration.deities,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        encounterTableGroups = try container.decodeContentsIfPresent(
            EncounterTableGroup.self,
            forKey: .encounterTableGroups,
            editions: editions,
        )
        feats = try container.decodeCopiesAndVersions(
            Feat.self,
            forKey: .feats,
            configuration: configuration.feats.feats,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        languages = try container.decodeContentsIfPresent(Language.Rules.self, forKey: .languages, editions: editions)
        nameTableGroups = try container.decodeContentsIfPresent(
            NameTableGroup.self,
            forKey: .nameTableGroups,
            editions: editions,
        )
        objects = try container.decodeCopies(
            Object.self,
            forKey: .objects,
            configuration: configuration.objects.objects,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        optionalFeatures = try container.decodeContentsIfPresent(
            OptionalFeature.self,
            forKey: .optionalFeatures,
            editions: editions,
        )
        psionics = try container.decodeCopies(
            Psionic.self,
            forKey: .psionics,
            configuration: configuration.psionics,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        let taxonomy = try container.decodeSpecies(
            forKey: .species,
            subspeciesKey: .subspecies,
            configuration: configuration.species,
            unresolved: &unresolved,
        )
        species = taxonomy.species.inferringEditions(from: editions)
        subspecies = taxonomy.subspecies.inferringEditions(from: editions)
        recipes = try container.decodeCopies(
            Recipe.self,
            forKey: .recipes,
            configuration: configuration.recipes.recipes,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        rewards = try container.decodeCopies(
            Reward.self,
            forKey: .rewards,
            configuration: configuration.rewards.rewards,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        tables = try container.decodeContentsIfPresent(Table.self, forKey: .tables, editions: editions)
        traps = try container.decodeContentsIfPresent(Trap.self, forKey: .traps, editions: editions)
        hazards = try container.decodeContentsIfPresent(Hazard.self, forKey: .hazards, editions: editions)
        rules = try container.decodeContentsIfPresent(Rule.self, forKey: .rules, editions: editions)
        vehicles = try container.decodeCopies(
            Vehicle.self,
            forKey: .vehicles,
            configuration: configuration.vehicles.vehicles,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        vehicleUpgrades = try container.decodeCopies(
            VehicleUpgrade.self,
            forKey: .vehicleUpgrades,
            configuration: configuration.vehicles.upgrades,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        skills = try container.decodeContentsIfPresent(Skill.Rules.self, forKey: .skills, editions: editions)
        senses = try container.decodeContentsIfPresent(Sense.Rules.self, forKey: .senses, editions: editions)
        decks = try container.decodeCopies(
            Deck.self,
            forKey: .decks,
            configuration: configuration.decks.decks,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        cards = try container.decodeCopies(
            Card.self,
            forKey: .cards,
            configuration: configuration.decks.cards,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)
        facilities = try container.decodeCopies(
            BastionFacility.self,
            forKey: .facilities,
            configuration: configuration.facilities.facilities,
            unresolved: &unresolved,
        ).inferringEditions(from: editions)

        if unresolved != UnresolvedCopiesError() {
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
        case psionicTypes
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
        // {"GD": {"full": "Greater Discipline", "short": "G. Discipline", "hasOrder": true}}
        psionicTypes = try container.decodeIfPresent([String: PsionicType].self, forKey: .psionicTypes)?
            .reduce(into: [:]) { $0[Psionic.PsionicType(tag: $1.key)] = $1.value } ?? [:]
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
        let psionicTypes: [String: PsionicType] = psionicTypes.reduce(into: [:]) { $0[$1.key.tag] = $1.value }
        try container.encodeIfPresent(!psionicTypes.isEmpty ? psionicTypes : nil, forKey: .psionicTypes)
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

extension Homebrew.Meta.PsionicType: Codable {
    enum CodingKeys: String, CodingKey {
        case name = "full"
        case abbreviation = "short"
        case color
        case hasOrder
        case isOrderInParentheses = "isAltDisplay"
    }

    public init(from decoder: any Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        name = try container.decode(String.self, forKey: .name)
        abbreviation = try container.decode(String.self, forKey: .abbreviation)
        color = try container.decodeIfPresent(String.self, forKey: .color)
        hasOrder = try container.decodeIfPresent(Bool.self, forKey: .hasOrder) ?? false
        isOrderInParentheses = try container.decodeIfPresent(Bool.self, forKey: .isOrderInParentheses) ?? false
    }

    public func encode(to encoder: any Encoder) throws {
        var container = encoder.container(keyedBy: CodingKeys.self)
        try container.encode(name, forKey: .name)
        try container.encode(abbreviation, forKey: .abbreviation)
        try container.encodeIfPresent(color, forKey: .color)
        try container.encodeIfPresent(hasOrder ? true : nil, forKey: .hasOrder)
        try container.encodeIfPresent(isOrderInParentheses ? true : nil, forKey: .isOrderInParentheses)
    }
}
