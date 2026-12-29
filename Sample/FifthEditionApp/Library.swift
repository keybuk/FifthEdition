//
//  Library.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation
import Observation

/// Content read from a 5etools source directory.
@MainActor
@Observable
final class Library {
    /// Rules for actions, grouped by source.
    private(set) var actions: [SourceGroup<Action.Rules>] = []

    /// Adventures, sorted by date of publication.
    private(set) var adventures: [SourceGroup<Adventure>] = []

    /// Backgrounds, grouped by source.
    private(set) var backgrounds: [SourceGroup<Background>] = []

    /// Mundane items and the rules that items refer to, or `nil` when they haven't been read.
    private(set) var baseItems: BaseItems?

    /// Bastion facilities, grouped by source.
    private(set) var bastionFacilities: [SourceGroup<BastionFacility>] = []

    /// Books, sorted by date of publication.
    private(set) var books: [SourceGroup<Book>] = []

    /// Boons, grouped by source.
    private(set) var boons: [SourceGroup<Boon>] = []

    /// Cards, grouped by source.
    private(set) var cards: [SourceGroup<Card>] = []

    /// Classes, grouped by source.
    private(set) var characterClasses: [SourceGroup<CharacterClass>] = []

    /// Character options, grouped by source.
    private(set) var characterOptions: [SourceGroup<CharacterOption>] = []

    /// Features of classes, by their identifiers.
    private(set) var classFeatures: [ClassFeature.Identifier: ClassFeature] = [:]

    /// Rules for conditions, grouped by source.
    private(set) var conditions: [SourceGroup<Condition.Rules>] = []

    /// Creatures, grouped by source.
    private(set) var creatures: [SourceGroup<Creature>] = []

    /// Cults, grouped by source.
    private(set) var cults: [SourceGroup<Cult>] = []

    /// Decks of cards, grouped by source.
    private(set) var decks: [SourceGroup<Deck>] = []

    /// Deities, grouped by source.
    private(set) var deities: [SourceGroup<Deity>] = []

    /// Rules for diseases, grouped by source.
    private(set) var diseases: [SourceGroup<Disease.Rules>] = []

    /// 5etools source directory that the content was read from, or `nil` before there is one.
    @ObservationIgnored private var directory: URL?

    /// Encounter tables, grouped by source.
    private(set) var encounterTables: [SourceGroup<EncounterTableGroup>] = []

    /// Feats, grouped by source.
    private(set) var feats: [SourceGroup<Feat>] = []

    /// Hazards, grouped by source.
    private(set) var hazards: [SourceGroup<Hazard>] = []

    /// Whether a directory is being read.
    private(set) var isLoading = false

    /// Rules for mastery properties, grouped by source.
    private(set) var itemMasteries: [SourceGroup<ItemMastery.Rules>] = []

    /// Rules for properties of items, grouped by source.
    private(set) var itemProperties: [SourceGroup<ItemProperty.Rules>] = []

    /// Items, grouped by source.
    private(set) var items: [SourceGroup<Item>] = []

    /// Rules for languages, grouped by source.
    private(set) var languages: [SourceGroup<Language.Rules>] = []

    /// Legendary groups, grouped by source.
    private(set) var legendaryGroups: [SourceGroup<LegendaryGroup>] = []

    /// Name tables, grouped by source.
    private(set) var nameTables: [SourceGroup<NameTableGroup>] = []

    /// Objects, grouped by source.
    private(set) var objects: [SourceGroup<Object>] = []

    /// Optional features, grouped by source.
    private(set) var optionalFeatures: [SourceGroup<OptionalFeature>] = []

    /// Psionics, grouped by source.
    private(set) var psionics: [SourceGroup<Psionic>] = []

    /// Recipes, grouped by source.
    private(set) var recipes: [SourceGroup<Recipe>] = []

    /// Rewards, grouped by source.
    private(set) var rewards: [SourceGroup<Reward>] = []

    /// Rules, grouped by source.
    private(set) var rules: [SourceGroup<Rule>] = []

    /// Rules for senses, grouped by source.
    private(set) var senses: [SourceGroup<Sense.Rules>] = []

    /// Rules for skills, grouped by source.
    private(set) var skills: [SourceGroup<Skill.Rules>] = []

    /// Species, grouped by source.
    private(set) var species: [SourceGroup<Species>] = []

    /// Spells, grouped by source.
    private(set) var spells: [SourceGroup<Spell>] = []

    /// Rules for statuses, grouped by source.
    private(set) var statuses: [SourceGroup<Status.Rules>] = []

    /// Subclasses, grouped by source.
    private(set) var subclasses: [SourceGroup<Subclass>] = []

    /// Features of subclasses, by their identifiers.
    private(set) var subclassFeatures: [SubclassFeature.Identifier: SubclassFeature] = [:]

    /// Tables, grouped by source.
    private(set) var tables: [SourceGroup<Table>] = []

    /// Traps, grouped by source.
    private(set) var traps: [SourceGroup<Trap>] = []

    /// Vehicles, grouped by source.
    private(set) var vehicles: [SourceGroup<Vehicle>] = []

    /// Vehicle upgrades, grouped by source.
    private(set) var vehicleUpgrades: [SourceGroup<VehicleUpgrade>] = []

    /// Whether nothing has been read.
    var isEmpty: Bool {
        actions.isEmpty
            && adventures.isEmpty
            && backgrounds.isEmpty
            && bastionFacilities.isEmpty
            && books.isEmpty
            && boons.isEmpty
            && cards.isEmpty
            && characterClasses.isEmpty
            && characterOptions.isEmpty
            && conditions.isEmpty
            && creatures.isEmpty
            && cults.isEmpty
            && decks.isEmpty
            && deities.isEmpty
            && diseases.isEmpty
            && encounterTables.isEmpty
            && feats.isEmpty
            && hazards.isEmpty
            && itemMasteries.isEmpty
            && itemProperties.isEmpty
            && items.isEmpty
            && languages.isEmpty
            && legendaryGroups.isEmpty
            && nameTables.isEmpty
            && objects.isEmpty
            && optionalFeatures.isEmpty
            && psionics.isEmpty
            && recipes.isEmpty
            && rewards.isEmpty
            && rules.isEmpty
            && senses.isEmpty
            && skills.isEmpty
            && species.isEmpty
            && spells.isEmpty
            && statuses.isEmpty
            && subclasses.isEmpty
            && tables.isEmpty
            && traps.isEmpty
            && vehicles.isEmpty
            && vehicleUpgrades.isEmpty
    }

    /// Sources of the content, sorted by date of publication.
    var sources: [Source] {
        let sources: [[Source]] = [
            actions.map(\.source),
            adventures.map(\.source),
            backgrounds.map(\.source),
            bastionFacilities.map(\.source),
            books.map(\.source),
            boons.map(\.source),
            cards.map(\.source),
            characterClasses.map(\.source),
            characterOptions.map(\.source),
            conditions.map(\.source),
            creatures.map(\.source),
            cults.map(\.source),
            decks.map(\.source),
            deities.map(\.source),
            diseases.map(\.source),
            encounterTables.map(\.source),
            feats.map(\.source),
            hazards.map(\.source),
            itemMasteries.map(\.source),
            itemProperties.map(\.source),
            items.map(\.source),
            languages.map(\.source),
            legendaryGroups.map(\.source),
            nameTables.map(\.source),
            objects.map(\.source),
            optionalFeatures.map(\.source),
            psionics.map(\.source),
            recipes.map(\.source),
            rewards.map(\.source),
            rules.map(\.source),
            senses.map(\.source),
            skills.map(\.source),
            species.map(\.source),
            spells.map(\.source),
            statuses.map(\.source),
            subclasses.map(\.source),
            tables.map(\.source),
            traps.map(\.source),
            vehicles.map(\.source),
            vehicleUpgrades.map(\.source),
        ]
        return Set(sources.joined()).sorted()
    }

    /// Returns the features of a subclass, including any that its other features refer to.
    /// - Parameter subclass: Subclass to find the features of.
    /// - Returns: Features, in no particular order, or none if there is no subclass.
    func features(of subclass: Subclass?) -> [SubclassFeature] {
        guard let subclass else { return [] }
        // A copy lists the features of its parent.
        let subclasses = Set(subclass.features.map(\.subclass) + [subclass.identifier])
        return subclassFeatures.values.filter { subclasses.contains($0.subclass) }
    }

    /// Returns the legendary group of a creature.
    /// - Parameter creature: Creature that may have one.
    /// - Returns: `nil` if the creature has none, or it isn't in the library.
    func legendaryGroup(of creature: Creature) -> LegendaryGroup? {
        guard let uid = creature.legendaryGroup else { return nil }
        return legendaryGroups.lazy.flatMap(\.contents).first { $0.uid == uid }
    }

    /// Returns a class.
    /// - Parameter uid: Identifier of the class.
    /// - Returns: `nil` if it isn't in the library.
    func characterClass(_ uid: UID) -> CharacterClass? {
        characterClasses.lazy.flatMap(\.contents).first { $0.uid == uid }
    }

    /// Returns the location that a reference to a class, a book or adventure, or an area of one, refers to.
    /// - Parameters:
    ///   - reference: Reference from markup.
    ///   - text: Book or adventure that the reference is in the text of, or `nil` when it is in other content.
    /// - Returns: `nil` if the reference is to something else, or to content that hasn't been read.
    func location(of reference: MarkupReference, in text: (any PublishedCorpus)? = nil) -> WindowLocation? {
        switch reference {
        // {@adventure Treasure|LMoP|2|Treasure|1}
        case let .adventure(id, chapter, section, index):
            guard let adventure = adventures.lazy.flatMap(\.contents).first(withID: id) else { return nil }
            return WindowLocation(
                kind: .adventures,
                identity: adventure.identity,
                chapter: ChapterLocation(chapter: chapter, section: section, index: index),
            )

        // {@area area 3|0a7}
        case let .area(id):
            guard let id, let text,
                  let index = text.entries.firstIndex(where: { $0.indexPath(ofEntryWithID: id) != nil })
            else { return nil }
            return WindowLocation(
                kind: text is Adventure ? .adventures : .books,
                identity: text.identity,
                chapter: ChapterLocation(index: index, place: .entry(id: id)),
            )

        // {@book chapter 9|PHB|9|Cover}
        case let .book(id, chapter, section, index):
            guard let book = books.lazy.flatMap(\.contents).first(withID: id) else { return nil }
            return WindowLocation(
                kind: .books,
                identity: book.identity,
                chapter: ChapterLocation(chapter: chapter, section: section, index: index),
            )

        // {@class barbarian|XPHB}
        case let .characterClass(name, source, nil, _, _):
            guard let characterClass = characterClass(UID(name, source: source ?? "PHB")) else { return nil }
            return WindowLocation(kind: .classes, identity: characterClass.identity)

        default:
            return nil
        }
    }

    /// Returns the content that a reference in markup refers to.
    ///
    /// Each kind of content has a source that a reference to it means when it doesn't give one.
    /// - Parameter reference: Reference from markup.
    /// - Returns: `nil` if the content hasn't been read, or is of a kind that the app doesn't display.
    func content(for reference: MarkupReference) -> ReferencedContent? {
        switch reference {
        // {@card Sun|Deck of Many Things|DMG}
        case let .card(name, set, source):
            let identifier = Card.Identifier(name, set: set ?? "none", source: source ?? "DMG")
            guard let card = cards.lazy.flatMap(\.contents).first(where: { $0.identifier == identifier })
            else { return nil }
            return .card(card)

        // {@class fighter|PHB|samurai|samurai|XGE}
        case let .characterClass(name, source, subclassName?, subclassSource, _):
            let identifier = Subclass.Identifier(
                subclassName,
                characterClass: UID(name, source: source ?? "PHB"),
                source: subclassSource ?? "PHB",
            )
            guard let subclass = subclass(identifier) else { return nil }
            return .subclass(subclass)

        // {@classFeature Rage|Barbarian||1}
        case .classFeature:
            guard let identifier = ClassFeature.Identifier(reference: reference),
                  let feature = classFeatures[identifier]
            else { return nil }
            return .classFeature(feature)

        // {@creature aboleth|XMM}
        case let .content(entity, name, source):
            return content(of: entity, named: name, source: source)

        // {@deity Tyr|Norse|PHB}
        case let .deity(name, pantheon, source):
            let pantheon: Pantheon = if let pantheon { Pantheon(rawValue: pantheon) } else { .forgottenRealms }
            let identifier = Deity.Identifier(name, pantheon: pantheon, source: source ?? "PHB")
            guard let deity = deities.lazy.flatMap(\.contents).first(where: { $0.identifier == identifier })
            else { return nil }
            return .deity(deity)

        // {@subclass Berserker|Barbarian|PHB|PHB}
        case .subclass:
            guard let identifier = Subclass.Identifier(reference: reference),
                  let subclass = subclass(identifier)
            else { return nil }
            return .subclass(subclass)

        // {@subclassFeature Frenzy|Barbarian||Berserker||3}
        case .subclassFeature:
            guard let identifier = SubclassFeature.Identifier(reference: reference),
                  let feature = subclassFeatures[identifier]
            else { return nil }
            return .subclassFeature(feature)

        default:
            return nil
        }
    }

    /// Returns the content of a kind that is identified by its name and source.
    /// - Parameters:
    ///   - entity: Kind of the content.
    ///   - name: Name of the content, in any case.
    ///   - source: Source identifier the content comes from, or `nil` for the one that a reference to the kind means.
    /// - Returns: `nil` if the content hasn't been read, or is of a kind that the app doesn't display.
    private func content(of entity: Entity, named name: String, source: String?) -> ReferencedContent? {
        switch entity {
        // {@action dash|XPHB}
        case .action:
            guard let rules = actions.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .action(rules)

        // {@background acolyte|XPHB}
        case .background:
            guard let background = backgrounds.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .background(background)

        // {@boon demonic boon of balor|MTF}
        case .boon:
            guard let boon = boons.lazy.flatMap(\.contents).first(named: name, source: source ?? "MTF")
            else { return nil }
            return .boon(boon)

        // {@charoption anvilwrought|MOT}
        case .characterOption:
            guard let characterOption = characterOptions.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "MOT")
            else { return nil }
            return .characterOption(characterOption)

        // {@condition prone|XPHB}
        case .condition:
            guard let rules = conditions.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .condition(rules)

        // {@cult cult of asmodeus|MTF}
        case .cult:
            guard let cult = cults.lazy.flatMap(\.contents).first(named: name, source: source ?? "MTF")
            else { return nil }
            return .cult(cult)

        // {@deck deck of many things|DMG}
        case .deck:
            guard let deck = decks.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .deck(deck)

        // {@disease cackle fever|XDMG}
        case .disease:
            guard let rules = diseases.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .disease(rules)

        // {@facility arcane study|XDMG}
        case .bastionFacility:
            guard let bastionFacility = bastionFacilities.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "XDMG")
            else { return nil }
            return .bastionFacility(bastionFacility)

        // {@feat alert|XPHB}
        case .feat:
            guard let feat = feats.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .feat(feat)

        // {@hazard green slime|XDMG}
        case .hazard:
            guard let hazard = hazards.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .hazard(hazard)

        // {@item bag of holding|XDMG}
        case .item:
            guard let item = items.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .item(item)

        // {@itemMastery Cleave}
        case .itemMastery:
            guard let itemMastery = itemMasteries.lazy.flatMap(\.contents).first(named: name, source: source ?? "XPHB")
            else { return nil }
            return .itemMastery(itemMastery)

        // {@itemProperty F|XPHB|Finesse}
        case .itemProperty:
            guard let rules = itemProperties.lazy.flatMap(\.contents).first(for: name, source: source ?? "PHB")
            else { return nil }
            return .itemProperty(rules)

        // {@language draconic|XPHB}
        case .language:
            guard let rules = languages.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .language(rules)

        // {@legroup unicorn}
        case .legendaryGroup:
            guard let legendaryGroup = legendaryGroups.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "MM")
            else { return nil }
            return .legendaryGroup(legendaryGroup)

        // {@creature aboleth|XMM}
        case .creature:
            guard let creature = creatures.lazy.flatMap(\.contents).first(named: name, source: source ?? "MM")
            else { return nil }
            return .creature(creature)

        // {@object ballista|DMG}
        case .object:
            guard let object = objects.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .object(object)

        // {@optfeature agonizing blast|XPHB}
        case .optionalFeature:
            guard let optionalFeature = optionalFeatures.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "PHB")
            else { return nil }
            return .optionalFeature(optionalFeature)

        // {@psionic mind thrust|UATheMysticClass}
        case .psionic:
            guard let psionic = psionics.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "UATheMysticClass")
            else { return nil }
            return .psionic(psionic)

        // {@race human|PHB}
        case .species:
            guard let species = species.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .species(species)

        // {@recipe braised lamb|HF}
        case .recipe:
            guard let recipe = recipes.lazy.flatMap(\.contents).first(named: name, source: source ?? "HF")
            else { return nil }
            return .recipe(recipe)

        // {@reward blessing of health|DMG}
        case .reward:
            guard let reward = rewards.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .reward(reward)

        // {@sense blindsight|XPHB}
        case .sense:
            guard let rules = senses.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .sense(rules)

        // {@skill Acrobatics|XPHB}
        case .skill:
            guard let rules = skills.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .skill(rules)

        // {@spell fireball|XPHB}
        case .spell:
            guard let spell = spells.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .spell(spell)

        // {@status concentration|XPHB}
        case .status:
            guard let rules = statuses.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .status(rules)

        // {@table damage types|PHB}
        case .table:
            guard let table = tables.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .table(table)

        // {@trap falling net|XDMG}
        case .trap:
            guard let trap = traps.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .trap(trap)

        // {@variantrule flanking|DMG}
        case .rule:
            guard let rule = rules.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .rule(rule)

        // {@vehicle galley|GoS}
        case .vehicle:
            guard let vehicle = vehicles.lazy.flatMap(\.contents).first(named: name, source: source ?? "GoS")
            else { return nil }
            return .vehicle(vehicle)

        // {@vehupgrade acidic bile sprayer|BGDIA}
        case .vehicleUpgrade:
            guard let vehicleUpgrade = vehicleUpgrades.lazy.flatMap(\.contents)
                .first(named: name, source: source ?? "GoS")
            else { return nil }
            return .vehicleUpgrade(vehicleUpgrade)

        default:
            return nil
        }
    }

    /// Returns the feature or feat that an entry refers to, as it is printed in place of the reference.
    /// - Parameter entry: Entry that refers to it.
    /// - Returns: `nil` if the feature or feat hasn't been read, or the entry doesn't refer to one.
    func entry(for entry: Entry) -> Entry? {
        switch entry {
        case let .refClassFeature(reference):
            guard let feature = classFeatures[reference.classFeature] else { return nil }
            return reference.printedEntry(for: feature)
        case let .refFeat(reference):
            guard let feat = feats.lazy.flatMap(\.contents).first(where: { $0.uid == reference.feat })
            else { return nil }
            return reference.printedEntry(for: feat)
        case let .refOptionalFeature(reference):
            guard let feature = optionalFeatures.lazy.flatMap(\.contents)
                .first(where: { $0.uid == reference.optionalFeature })
            else { return nil }
            return reference.printedEntry(for: feature)
        case let .refSubclassFeature(reference):
            guard let feature = subclassFeatures[reference.subclassFeature] else { return nil }
            return reference.printedEntry(for: feature)
        default:
            return nil
        }
    }

    /// Returns the content of any kind whose name contains text.
    /// - Parameter searchText: Text to search for.
    /// - Returns: Content grouped by source.
    func searchResults(for searchText: String) -> [SourceGroup<SearchResult>] {
        let results: [[SourceGroup<SearchResult>]] = [
            actions.searchResults(for: searchText, kind: .actions),
            adventures.searchResults(for: searchText, kind: .adventures),
            backgrounds.searchResults(for: searchText, kind: .backgrounds),
            bastionFacilities.searchResults(for: searchText, kind: .bastionFacilities),
            books.searchResults(for: searchText, kind: .books),
            boons.searchResults(for: searchText, kind: .boons),
            cards.searchResults(for: searchText, kind: .cards),
            characterClasses.searchResults(for: searchText, kind: .classes),
            characterOptions.searchResults(for: searchText, kind: .characterOptions),
            conditions.searchResults(for: searchText, kind: .conditions),
            creatures.searchResults(for: searchText, kind: .creatures),
            cults.searchResults(for: searchText, kind: .cults),
            decks.searchResults(for: searchText, kind: .decks),
            deities.searchResults(for: searchText, kind: .deities),
            diseases.searchResults(for: searchText, kind: .diseases),
            encounterTables.searchResults(for: searchText, kind: .encounterTables),
            feats.searchResults(for: searchText, kind: .feats),
            hazards.searchResults(for: searchText, kind: .hazards),
            itemMasteries.searchResults(for: searchText, kind: .itemMasteries),
            itemProperties.searchResults(for: searchText, kind: .itemProperties),
            items.searchResults(for: searchText, kind: .items),
            languages.searchResults(for: searchText, kind: .languages),
            legendaryGroups.searchResults(for: searchText, kind: .legendaryGroups),
            nameTables.searchResults(for: searchText, kind: .nameTables),
            objects.searchResults(for: searchText, kind: .objects),
            optionalFeatures.searchResults(for: searchText, kind: .optionalFeatures),
            psionics.searchResults(for: searchText, kind: .psionics),
            recipes.searchResults(for: searchText, kind: .recipes),
            rewards.searchResults(for: searchText, kind: .rewards),
            rules.searchResults(for: searchText, kind: .rules),
            senses.searchResults(for: searchText, kind: .senses),
            skills.searchResults(for: searchText, kind: .skills),
            species.searchResults(for: searchText, kind: .species),
            spells.searchResults(for: searchText, kind: .spells),
            statuses.searchResults(for: searchText, kind: .statuses),
            subclasses.searchResults(for: searchText, kind: .subclasses),
            tables.searchResults(for: searchText, kind: .tables),
            traps.searchResults(for: searchText, kind: .traps),
            vehicles.searchResults(for: searchText, kind: .vehicles),
            vehicleUpgrades.searchResults(for: searchText, kind: .vehicleUpgrades),
        ]
        return results.joined().mergedBySource()
    }

    /// Returns a subclass.
    /// - Parameter identifier: Identifier of the subclass.
    /// - Returns: `nil` if it isn't in the library.
    func subclass(_ identifier: Subclass.Identifier) -> Subclass? {
        subclasses.lazy.flatMap(\.contents).first { $0.identifier == identifier }
    }

    /// Returns the subclasses that a character of a class may choose.
    /// - Parameter characterClass: Class to find the subclasses of.
    /// - Returns: Subclasses, sorted by name.
    func subclasses(of characterClass: CharacterClass) -> [Subclass] {
        subclasses
            .flatMap(\.contents)
            .filter { subclass in
                subclass.characterClass == characterClass.uid
                    || characterClass.subclassesFrom.contains(subclass.characterClass)
            }
            .sorted { $0.name.localizedStandardCompare($1.name) == .orderedAscending }
    }

    /// Reads the text of a book or adventure, which is only read when it is needed.
    /// - Parameter corpus: Book or adventure to read the text of.
    /// - Returns: The book or adventure with its text, or `nil` if there is none.
    /// - Throws: ``LoadError`` if the file can't be read.
    func text<Corpus: PublishedCorpus>(of corpus: Corpus) async throws -> Corpus? {
        guard let directory else { return nil }

        // A directory chosen in the Open dialog can only be read between these calls.
        let isAccessing = directory.startAccessingSecurityScopedResource()
        defer {
            if isAccessing {
                directory.stopAccessingSecurityScopedResource()
            }
        }

        let loader = DataLoader(directory: directory)
        return switch corpus {
        case let adventure as Adventure: try await loader.text(of: adventure) as? Corpus
        case let book as Book: try await loader.text(of: book) as? Corpus
        default: nil
        }
    }

    /// Replaces the content with that of a 5etools source directory.
    ///
    /// The content is left as it was if the directory can't be read.
    /// - Parameter directory: 5etools source directory.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func load(from directory: URL) async throws {
        isLoading = true
        defer { isLoading = false }

        // A directory chosen in the Open dialog can only be read between these calls.
        let isAccessing = directory.startAccessingSecurityScopedResource()
        defer {
            if isAccessing {
                directory.stopAccessingSecurityScopedResource()
            }
        }

        let loader = DataLoader(directory: directory)
        async let baseItems = loader.baseItems()
        let loadedContent = try await loader.content()

        async let actions = loadedContent.groups(of: Action.Rules.self)
        async let adventures = loadedContent.corpusGroups(of: Adventure.self)
        async let backgrounds = loadedContent.groups(of: Background.self)
        async let bastionFacilities = loadedContent.groups(of: BastionFacility.self)
        async let books = loadedContent.corpusGroups(of: Book.self)
        async let boons = loadedContent.groups(of: Boon.self)
        async let cards = loadedContent.groups(of: Card.self)
        async let characterClasses = loadedContent.groups(of: CharacterClass.self)
        async let characterOptions = loadedContent.groups(of: CharacterOption.self)
        async let classFeatures = loadedContent.classFeatures()
        async let conditions = loadedContent.groups(of: Condition.Rules.self)
        async let creatures = loadedContent.groups(of: Creature.self)
        async let cults = loadedContent.groups(of: Cult.self)
        async let decks = loadedContent.groups(of: Deck.self)
        async let deities = loadedContent.groups(of: Deity.self)
        async let diseases = loadedContent.groups(of: Disease.Rules.self)
        async let encounterTables = loadedContent.groups(of: EncounterTableGroup.self)
        async let feats = loadedContent.groups(of: Feat.self)
        async let hazards = loadedContent.groups(of: Hazard.self)
        async let itemMasteries = loadedContent.groups(of: ItemMastery.Rules.self)
        async let itemProperties = loadedContent.groups(of: ItemProperty.Rules.self)
        async let items = loadedContent.itemGroups()
        async let languages = loadedContent.groups(of: Language.Rules.self)
        async let legendaryGroups = loadedContent.groups(of: LegendaryGroup.self)
        async let nameTables = loadedContent.groups(of: NameTableGroup.self)
        async let objects = loadedContent.groups(of: Object.self)
        async let optionalFeatures = loadedContent.groups(of: OptionalFeature.self)
        async let psionics = loadedContent.groups(of: Psionic.self)
        async let recipes = loadedContent.groups(of: Recipe.self)
        async let rewards = loadedContent.groups(of: Reward.self)
        async let rules = loadedContent.groups(of: Rule.self)
        async let senses = loadedContent.groups(of: Sense.Rules.self)
        async let skills = loadedContent.groups(of: Skill.Rules.self)
        async let species = loadedContent.speciesGroups()
        async let spells = loadedContent.groups(of: Spell.self)
        async let statuses = loadedContent.groups(of: Status.Rules.self)
        async let subclasses = loadedContent.groups(of: Subclass.self)
        async let subclassFeatures = loadedContent.subclassFeatures()
        async let tables = loadedContent.groups(of: Table.self)
        async let traps = loadedContent.groups(of: Trap.self)
        async let vehicles = loadedContent.groups(of: Vehicle.self)
        async let vehicleUpgrades = loadedContent.groups(of: VehicleUpgrade.self)

        // Nothing is replaced until everything has been read.
        let content = try await (
            actions,
            adventures,
            backgrounds,
            baseItems,
            bastionFacilities,
            books,
            boons,
            cards,
            characterClasses,
            characterOptions,
            classFeatures,
            conditions,
            creatures,
            cults,
            decks,
            deities,
            diseases,
            encounterTables,
            feats,
            hazards,
            itemMasteries,
            itemProperties,
            items,
            languages,
            legendaryGroups,
            nameTables,
            objects,
            optionalFeatures,
            psionics,
            recipes,
            rewards,
            rules,
            senses,
            skills,
            species,
            spells,
            statuses,
            subclasses,
            subclassFeatures,
            tables,
            traps,
            vehicles,
            vehicleUpgrades,
        )
        (
            self.actions,
            self.adventures,
            self.backgrounds,
            self.baseItems,
            self.bastionFacilities,
            self.books,
            self.boons,
            self.cards,
            self.characterClasses,
            self.characterOptions,
            self.classFeatures,
            self.conditions,
            self.creatures,
            self.cults,
            self.decks,
            self.deities,
            self.diseases,
            self.encounterTables,
            self.feats,
            self.hazards,
            self.itemMasteries,
            self.itemProperties,
            self.items,
            self.languages,
            self.legendaryGroups,
            self.nameTables,
            self.objects,
            self.optionalFeatures,
            self.psionics,
            self.recipes,
            self.rewards,
            self.rules,
            self.senses,
            self.skills,
            self.species,
            self.spells,
            self.statuses,
            self.subclasses,
            self.subclassFeatures,
            self.tables,
            self.traps,
            self.vehicles,
            self.vehicleUpgrades,
        ) = content
        self.directory = directory
    }
}

private extension ChapterLocation {
    /// Creates the location that a reference to a book or adventure gives.
    /// - Parameters:
    ///   - chapter: Index of the chapter, or `nil` if the reference is to the whole of the book or adventure.
    ///   - section: Heading in the chapter, or `nil` for the beginning.
    ///   - index: Which of the headings with the same name it is, or `nil` for the first.
    init?(chapter: Int?, section: String?, index: Int?) {
        guard let chapter else { return nil }
        self.init(index: chapter)
        if let section {
            place = .heading(section, index: index ?? 0)
        }
    }
}

private extension Sequence where Element: PublishedContent {
    /// Returns the content with an identity.
    /// - Parameters:
    ///   - name: Name of the content, in any case.
    ///   - source: Source identifier the content comes from.
    /// - Returns: `nil` if there is no such content.
    func first(named name: String, source: String) -> Element? {
        let uid = UID(name, source: source)
        return first { $0.uid == uid }
    }
}

private extension Sequence where Element: PublishedCorpus {
    /// Returns the book or adventure with an identifier.
    /// - Parameter id: Identifier of the book or adventure, in any case.
    /// - Returns: `nil` if there is no such book or adventure.
    func first(withID id: String?) -> Element? {
        guard let id else { return nil }
        return first { $0.id.caseInsensitiveCompare(id) == .orderedSame }
    }
}

private extension Sequence<ItemProperty.Rules> {
    /// Returns the rules for a property.
    /// - Parameters:
    ///   - abbreviation: Abbreviation that identifies the property, in any case.
    ///   - source: Source identifier the rules come from.
    /// - Returns: `nil` if there are no such rules.
    func first(for abbreviation: String, source: String) -> ItemProperty.Rules? {
        let uid = UID(abbreviation, source: source)
        return first { Sourced($0.property, source: $0.source).uid == uid }
    }
}

private extension Sequence {
    /// Returns the content whose name contains text.
    /// - Parameters:
    ///   - searchText: Text to search for.
    ///   - kind: Kind of the content.
    /// - Returns: Groups that have matching content.
    func searchResults<Content: CodableContent>(
        for searchText: String,
        kind: ContentKind,
    ) -> [SourceGroup<SearchResult>] where Element == SourceGroup<Content> {
        compactMap { group in
            let results = group.contents
                .filter { $0.name.localizedStandardContains(searchText) }
                .map { SearchResult(content: $0, kind: kind) }
            return if results.isEmpty { nil } else { SourceGroup(contents: results, source: group.source) }
        }
    }
}
