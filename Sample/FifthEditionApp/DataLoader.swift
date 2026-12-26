//
//  DataLoader.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation

/// Reads content from a 5etools source directory.
struct DataLoader {
    /// 5etools source directory.
    let directory: URL

    /// Reads the rules for every action.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func actions() async throws -> [SourceGroup<Action.Rules>] {
        try decode(Actions.self, at: Actions.jsonPath).actions.groupedBySource(sources())
    }

    /// Reads every background.
    /// - Returns: Backgrounds grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func backgrounds() async throws -> [SourceGroup<Background>] {
        try decode(Backgrounds.self, at: Backgrounds.jsonPath).backgrounds.groupedBySource(sources())
    }

    /// Reads the mundane items and the rules that items refer to.
    /// - Returns: Items and rules.
    /// - Throws: ``LoadError`` if the file can't be read.
    func baseItems() async throws -> BaseItems {
        try decode(BaseItems.self, at: BaseItems.jsonPath)
    }

    /// Reads every character option.
    /// - Returns: Character options grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func characterOptions() async throws -> [SourceGroup<CharacterOption>] {
        try decode(CharacterOptions.self, at: CharacterOptions.jsonPath).characterOptions.groupedBySource(sources())
    }

    /// Reads the rules for every condition.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func conditions() async throws -> [SourceGroup<Condition.Rules>] {
        try decode(ConditionsAndDiseases.self, at: ConditionsAndDiseases.jsonPath).conditions
            .groupedBySource(sources())
    }

    /// Reads every creature, resolving those that are copies.
    /// - Returns: Creatures grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func creatures() async throws -> [SourceGroup<Creature>] {
        let templates = try decode(CreatureTemplates.self, at: CreatureTemplates.jsonPath)
        var configuration = CopyDecodingConfiguration<Creature>(
            templates: Dictionary(templates.templates.map { ($0.uid, $0) }, uniquingKeysWith: { first, _ in first }),
        )

        // Creatures may be copies of those in another bestiary, so each bestiary that needs more creatures is retried
        // once those that can be decoded have been.
        var creatures: [Creature] = []
        var pending = try paths(inIndex: Bestiary.jsonIndexPath, basePath: Bestiary.jsonBasePath)
        while !pending.isEmpty {
            let results = try await concurrentMap(pending) { [configuration] path in
                do {
                    return try decode(Bestiary.self, at: path, configuration: configuration).creatures
                } catch let error as LoadError where error.underlyingError is UnresolvedCopiesError {
                    return nil
                }
            }

            for creature in results.values.joined() {
                creatures.append(creature)
                configuration.parents[creature.uid] = creature
            }

            let unresolved = pending.filter { results[$0] == nil }
            if unresolved.count == pending.count {
                // Nothing more can be resolved, so decode one again for its error.
                _ = try decode(Bestiary.self, at: unresolved[0], configuration: configuration)
            }
            pending = unresolved
        }

        return try creatures.groupedBySource(sources())
    }

    /// Reads the rules for every disease.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func diseases() async throws -> [SourceGroup<Disease.Rules>] {
        try decode(ConditionsAndDiseases.self, at: ConditionsAndDiseases.jsonPath).diseases
            .groupedBySource(sources())
    }

    /// Reads every feat.
    /// - Returns: Feats grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func feats() async throws -> [SourceGroup<Feat>] {
        try decode(Feats.self, at: Feats.jsonPath).feats.groupedBySource(sources())
    }

    /// Reads every hazard.
    /// - Returns: Hazards grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func hazards() async throws -> [SourceGroup<Hazard>] {
        try decode(TrapsAndHazards.self, at: TrapsAndHazards.jsonPath).hazards.groupedBySource(sources())
    }

    /// Reads the rules for every mastery property.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func itemMasteries() async throws -> [SourceGroup<ItemMastery.Rules>] {
        try decode(BaseItems.self, at: BaseItems.jsonPath).masteries.groupedBySource(sources())
    }

    /// Reads the rules for every property of an item.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func itemProperties() async throws -> [SourceGroup<ItemProperty.Rules>] {
        try decode(BaseItems.self, at: BaseItems.jsonPath).properties.groupedBySource(sources())
    }

    /// Reads every item, including those that magic variants make.
    /// - Returns: Items grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func items() async throws -> [SourceGroup<Item>] {
        let baseItems = try await baseItems().items
        let items = try decode(Items.self, at: Items.jsonPath)
        let variants = try decode(MagicVariants.self, at: MagicVariants.jsonPath).variants

        // The magic is listed on each item that can have it, and by itself, as the books print it.
        let magicItems = variants.flatMap { variant in
            baseItems.compactMap { variant.item(from: $0) }
        } + variants.map(\.item)

        // An item in the data is listed rather than the same one made from a variant, and an item that has the same
        // name as its magic is listed rather than the magic.
        let uniqueItems = Dictionary(
            (baseItems + items.items + items.groups + magicItems).map { ($0.uid, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        return try uniqueItems.values.groupedBySource(sources())
    }

    /// Reads the rules for every language.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func languages() async throws -> [SourceGroup<Language.Rules>] {
        try decode(Languages.self, at: Languages.jsonPath).languages.groupedBySource(sources())
    }

    /// Reads every legendary group.
    /// - Returns: Legendary groups grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func legendaryGroups() async throws -> [SourceGroup<LegendaryGroup>] {
        let templates = try decode(CreatureTemplates.self, at: CreatureTemplates.jsonPath).legendaryGroupTemplates
        let groups = try decode(
            LegendaryGroups.self,
            at: LegendaryGroups.jsonPath,
            configuration: CopyDecodingConfiguration(
                templates: Dictionary(templates.map { ($0.uid, $0) }, uniquingKeysWith: { first, _ in first }),
            ),
        ).legendaryGroups
        return try groups.groupedBySource(sources())
    }

    /// Reads every object.
    /// - Returns: Objects grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func objects() async throws -> [SourceGroup<Object>] {
        try decode(Objects.self, at: Objects.jsonPath).objects.groupedBySource(sources())
    }

    /// Reads every optional feature.
    /// - Returns: Optional features grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func optionalFeatures() async throws -> [SourceGroup<OptionalFeature>] {
        try decode(OptionalFeatures.self, at: OptionalFeatures.jsonPath).optionalFeatures.groupedBySource(sources())
    }

    /// Reads every rule.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func rules() async throws -> [SourceGroup<Rule>] {
        try decode(Rules.self, at: Rules.jsonPath).rules.groupedBySource(sources())
    }

    /// Reads the rules for every sense.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func senses() async throws -> [SourceGroup<Sense.Rules>] {
        try decode(Senses.self, at: Senses.jsonPath).senses.groupedBySource(sources())
    }

    /// Reads the rules for every skill.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func skills() async throws -> [SourceGroup<Skill.Rules>] {
        try decode(Skills.self, at: Skills.jsonPath).skills.groupedBySource(sources())
    }

    /// Reads every species, and the species that each subspecies makes.
    /// - Returns: Species grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func species() async throws -> [SourceGroup<Species>] {
        let taxonomy = try decode(Taxonomy.self, at: Taxonomy.jsonPath)
        var species = Dictionary(taxonomy.species.map { ($0.uid, $0) }, uniquingKeysWith: { first, _ in first })
        let mergedSpecies = taxonomy.subspecies.compactMap { species[$0.species]?.merging($0) }

        // A subspecies without a name of its own, such as that of the human, takes the place of its species.
        species.merge(mergedSpecies.map { ($0.uid, $0) }, uniquingKeysWith: { _, merged in merged })
        return try species.values.groupedBySource(sources())
    }

    /// Reads every spell.
    /// - Returns: Spells grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func spells() async throws -> [SourceGroup<Spell>] {
        let paths = try paths(inIndex: Spells.jsonIndexPath, basePath: Spells.jsonBasePath)
        let spells = try await concurrentMap(paths) { path in
            try decode(Spells.self, at: path).spells
        }

        return try spells.values.joined().groupedBySource(sources())
    }

    /// Reads the rules for every status.
    /// - Returns: Rules grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func statuses() async throws -> [SourceGroup<Status.Rules>] {
        try decode(ConditionsAndDiseases.self, at: ConditionsAndDiseases.jsonPath).statuses
            .groupedBySource(sources())
    }

    /// Reads every published table.
    /// - Returns: Tables grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func tables() async throws -> [SourceGroup<Table>] {
        try decode(Tables.self, at: Tables.jsonPath).tables.groupedBySource(sources())
    }

    /// Reads every trap.
    /// - Returns: Traps grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func traps() async throws -> [SourceGroup<Trap>] {
        try decode(TrapsAndHazards.self, at: TrapsAndHazards.jsonPath).traps.groupedBySource(sources())
    }

    /// Reads every vehicle.
    /// - Returns: Vehicles grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func vehicles() async throws -> [SourceGroup<Vehicle>] {
        try decode(Vehicles.self, at: Vehicles.jsonPath).vehicles.groupedBySource(sources())
    }

    /// Reads every upgrade for vehicles.
    /// - Returns: Vehicle upgrades grouped by source.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func vehicleUpgrades() async throws -> [SourceGroup<VehicleUpgrade>] {
        try decode(Vehicles.self, at: Vehicles.jsonPath).upgrades.groupedBySource(sources())
    }

    /// Transforms the content of files concurrently.
    /// - Parameters:
    ///   - paths: Paths of the files within the 5etools source.
    ///   - transform: Transforms the path of a file, returning `nil` to leave it out.
    /// - Returns: Transformed values, by path.
    /// - Throws: First error thrown by `transform`.
    private func concurrentMap<Value: Sendable>(
        _ paths: [String],
        transform: @escaping @Sendable (String) throws -> Value?,
    ) async throws -> [String: Value] {
        try await withThrowingTaskGroup(of: (String, Value?).self) { group in
            for path in paths {
                group.addTask { try (path, transform(path)) }
            }

            return try await group.reduce(into: [:]) { values, result in
                values[result.0] = result.1
            }
        }
    }

    /// Decodes a file.
    /// - Parameters:
    ///   - type: Type to decode.
    ///   - path: Path of the file within the 5etools source.
    /// - Returns: Decoded value.
    /// - Throws: ``LoadError`` if the file can't be read.
    private func decode<T: Decodable>(_ type: T.Type, at path: String) throws -> T {
        do {
            return try JSONDecoder().decode(type, from: Data(contentsOf: directory.appending(path: path)))
        } catch {
            throw LoadError(path: path, underlyingError: error)
        }
    }

    /// Decodes a file with a configuration.
    /// - Parameters:
    ///   - type: Type to decode.
    ///   - path: Path of the file within the 5etools source.
    ///   - configuration: Configuration to decode with.
    /// - Returns: Decoded value.
    /// - Throws: ``LoadError`` if the file can't be read.
    private func decode<T: DecodableWithConfiguration>(
        _ type: T.Type,
        at path: String,
        configuration: T.DecodingConfiguration,
    ) throws -> T {
        do {
            let data = try Data(contentsOf: directory.appending(path: path))
            return try JSONDecoder().decode(type, from: data, configuration: configuration)
        } catch {
            throw LoadError(path: path, underlyingError: error)
        }
    }

    /// Reads an index of files.
    /// - Parameters:
    ///   - indexPath: Path of the index within the 5etools source.
    ///   - basePath: Path of the directory containing the files.
    /// - Returns: Paths of the files within the 5etools source.
    /// - Throws: ``LoadError`` if the index can't be read.
    private func paths(inIndex indexPath: String, basePath: String) throws -> [String] {
        try decode(Index.self, at: indexPath).entries.values.sorted().map { "\(basePath)/\($0)" }
    }

    /// Reads the books and adventures.
    /// - Returns: Sources by identifier.
    /// - Throws: ``LoadError`` if either file can't be read.
    private func sources() throws -> [String: Source] {
        let books = try decode(Books.self, at: Books.jsonPath).books
            .map { Source(id: $0.source, name: $0.name, published: $0.published) }
        let adventures = try decode(Adventures.self, at: Adventures.jsonPath).adventures
            .map { Source(id: $0.source, name: $0.name, published: $0.published) }
        return Dictionary((books + adventures).map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
    }
}
