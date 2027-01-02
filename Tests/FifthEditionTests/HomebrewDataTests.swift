//
//  HomebrewDataTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

/// Name of the environment variable giving the location of a homebrew checkout.
private let homebrewEnvironmentVariable = "FIFTHEDITION_HOMEBREW"

/// Tests that decode published homebrew, which copies content of the books.
///
/// These are skipped unless the `FIFTHEDITION_HOMEBREW` environment variable is set to the location of a checkout of
/// the homebrew repository, as well as that of ``DataTests``.
@Suite(
    .enabled(
        if: ProcessInfo.processInfo.environment[homebrewEnvironmentVariable] != nil && DataTests.directory != nil,
        "Set \(homebrewEnvironmentVariable) to a homebrew checkout, and FIFTHEDITION_DATA to a 5etools checkout",
    ),
)
struct HomebrewDataTests {
    /// Location of the homebrew checkout.
    static let directory: URL? = ProcessInfo.processInfo.environment[homebrewEnvironmentVariable].map {
        URL(fileURLWithPath: $0, isDirectory: true)
    }

    /// Files that can't be decoded, by the first thing wrong with each.
    ///
    /// Remove a file from here when implementing what it needs. The 2024 version of "Sands of Doom" is being played, so
    /// it can never be on the list.
    static let knownFailures: [String: Set<String>] = [
        "It changes a copy in a way that isn't supported.": [
            "adventure/Bryan Mayle; Battle of the Bands.json",
            "adventure/Kobold Press; Prepared The Expanded Collection.json",
            "book/Giddy; Sane Magic Item Prices Expanded.json",
            "collection/Beadle & Grimm's; Faster, Purple Worm! Everybody Dies, Vol. 1.json",
            "collection/Keith Baker; Keith Baker Kanon.json",
            "collection/MonkeyDM; Steinhardt's Guide to the Eldritch Hunt.json",
            "creature/William Rotor; Outclassed - The NPC Statblock Compendium.json",
        ],
        "It changes a feature that the class it copies doesn't have.": [
            "collection/DnDShorts; DMs Secret Weapon Magazine 2024.json",
            "collection/Leprouse Harry; Magnum Opus of the Mad Leper.json",
            "collection/Spaghetti0; Patreon.json",
        ],
        "It changes the text of a version in a way that isn't supported.": [
            "adventure/Wyatt Trull; Dungeon of the Mad Mage Companion - Complete Edition.json",
            "class/Ninefold Library; Quets Psionic Archive - Volume I.json",
            "collection/1985 Games; Obojima - Tales from Yatamon.json",
            "collection/Lord Woolfy; Woolfy's Brew Cabinet.json",
        ],
        "It copies content of a file that is on this list.": [
            "adventure/Kobold Press; Northlands Sagas.json",
            "adventure/MonkeyDM; Heresy of Steel - A Steinhardt's Adventure.json",
        ],
        "It copies content that no file has.": [
            "subclass/Wizards of the Coast; Horror Subclasses Extended.json",
            "subclass/Wizards of the Coast; The Revised Ranger Extended Subclasses.json",
        ],
        "It has a bonus that isn't a number.": [
            "class/DXHHH101; The Marksman.json",
            "class/Mage Hand Press; Gunslinger.json",
            "collection/Ghostfire Gaming; Grim Hollow - Monster Grimoire - 2024.json",
            "collection/Ghostfire Gaming; Grim Hollow - The Monster Grimoire.json",
            "collection/Mage Hand Press; Valda's Spire of Secrets - 2024.json",
            "collection/Niels de Jong; Legacy of the Dragon.json",
            "collection/The Voice Before Time; The Book of All Things.json",
            "item/Kobold Press; Vault of Magic.json",
            "item/Web Community; Shops of Barovia.json",
            "subclass/Mage Hand Press; Gunslinger Extras.json",
        ],
        "It has a class with twelve hit dice.": [
            "class/Tandra_Boy; The Empowered.json",
        ],
        "It has a kind of content that only homebrew has.": [
            "adventure/Arcanum Worlds; Odyssey of the Dragonlords.json",
            "collection/Ghostfire Gaming; Grim Hollow - Player's Guide - 2024.json",
            "collection/Kobold Press; Northlands Worldbook.json",
            "collection/Metis Creative; Historica Arcanum - Echoes Of Renaissance.json",
            "collection/badooga; Badooga's Exploration Guidelines.json",
            "collection/badooga; Elder Evils.json",
            "vehicle/Sample - Giddy; Coracle.json",
        ],
        "It has a list that is null.": [
            "class/Taron Pounds; Merchant.json",
            "collection/Darrington Press; Tal'Dorei Campaign Setting Reborn.json",
            "collection/Lion Forge; Rolled and Told.json",
        ],
        "It has a number of charges that is text.": [
            "adventure/Kobold Press; Tome of Beasts 3 Lairs.json",
            "book/Goob the Goblin; A Guide for Warlocks, Mysteries of Magic.json",
        ],
        "It has a number that is text.": [
            "adventure/JVC Parry; Call from the Deep.json",
            "collection/Mogrit; The Technomancer's Textbook.json",
            "collection/Tyler Stokes; Belzor's Magical Manifesto.json",
        ],
        "It has a prerequisite of a spell in a form that isn't supported.": [
            "collection/Mage Hand Press; Valda's Spire of Secrets - 2014.json",
        ],
        "It has a range that is text.": [
            "book/MCDM Productions; Arcadia Issue 11.json",
            "collection/Loot Tavern; Heliana's Field Notes Vol. 2025.json",
            "collection/Monte Cook; Arcana of the Ancients.json",
            "item/Foxfire94; Armour, Items, and Weapons Galore.json",
            "item/Jon Bupp; Bazaar of the Bizarre Archer's Best Friend.json",
        ],
        "It has a skill or tool that only homebrew has.": [
            "adventure/Eventyr Games; Kraken's Gamble.json",
            "class/KibblesTasty; Psion.json",
            "collection/1985 Games; Obojima - Tales from the Tall Grass.json",
            "collection/Free League; The Lord of the Rings Roleplaying.json",
            "collection/Keith Baker; Frontiers of Eberron Quickstone.json",
            "collection/Mage Hand Press; Dark Matter - 2014.json",
            "collection/Mage Hand Press; Dark Matter - 2024.json",
            "collection/Nedrapter; Nedrapter's Expanded Dangers.json",
            "collection/Plus Three Press; Crystalpunk Campaign Guide.json",
            "collection/Privateer Press; Iron Kingdoms Requiem - Deep Wild.json",
        ],
        "It has a spell that costs a fraction of a copper piece.": [
            "collection/Rynosaur94; Planeshift Equestria.json",
        ],
        "It has a spell whose material component is false.": [
            "collection/Modnar; Modnar's Manual of Multiple Métier.json",
        ],
        "It has a vehicle without a width.": [
            "collection/Jasmine Yang; Hamund's Harvesting Handbook I.json",
        ],
        "It has an item with more than one choice of ability scores.": [
            "adventure/Adult Swim; Tigtone & The Never-Stopping Prophecy.json",
        ],
        "It has damage that isn't dice.": [
            "class/MCDM Productions; Beastheart.json",
            "collection/Bonus Action; Bonus Action.json",
            "collection/Jasmine Yang; Hamund's Harvesting Handbook III.json",
            "collection/Nord Games; Game Master's Toolbox Ultimate NPCs Skulduggery.json",
            "collection/badooga; Libris Mortis.json",
            "item/Jafner; Exotic Weapons.json",
            "item/Web Community; Community Items Collection.json",
        ],
        "It has starting equipment in a form that isn't supported.": [
            "class/Mage Hand Press; Complete Binder.json",
            "collection/Ghostfire Gaming; Grim Hollow - Player's Guide - 2014.json",
        ],
        "It has the ability of the spells of an item in a form that isn't supported.": [
            "collection/DnDShorts; DMs Secret Weapon Magazine.json",
            "collection/Ghostfire Gaming; Dungeons of Drakkenheim.json",
        ],
        "It leaves out a name or a source.": [
            "class/DXHHH101, Sinder, Superxavman; Sorcerer, Revitalized.json",
            "collection/Amellwind; Amellwind's Guide to Monster Hunting.json",
            "collection/Paper Minitures; Jarlaxle's Bag of Everything.json",
            "collection/Pointy Hat; Arcane Codex.json",
            "collection/Sean O'Connor; Inkantations.json",
            "creature/Dragonix; Monster Manual Expanded - 2024.json",
            "item/Wraith Wright Productions; Comprehensive Equipment Manual.json",
            "subclass/Fireally; Retroactive_Reestablished.json",
        ],
        "It lists spells by level in a form that isn't supported.": [
            "subclass/Korvinagor; Circle of the Air.json",
        ],
        "It misspells a poison or a tier.": [
            "book/Mistfactor Press; Van Richten's Encyclopedia of Darklords & Domains Volume 1.json",
            "collection/Morgan; Morgan's Arsenal of DM Tools.json",
            "collection/Storyteller; World of Collabris.json",
            "collection/hafdon; zorq.json",
        ],
        "It names a feature without its source.": [
            "subclass/Esquizofrenia Coletiva com Amigo; Art Domain.json",
        ],
        "Its armor proficiency is the name of an item.": [
            "class/Benjamin Huffman; The Magus - 2024.json",
            "collection/Ghostfire Gaming; Vampire - The Masquerade - Bound by Blood.json",
        ],
        "Its magic sets the price of an item in a form that isn't supported.": [
            "collection/Aeron Drake; Modern Handbook.json",
            "collection/Heavyarms; The Complete Armorer's Handbook.json",
            "collection/KibblesTasty; Kibbles' Crafting Guide.json",
            "collection/Sokan; Yastah.json",
            "collection/The Last Archivist; Fragments of the Forbidden Tome.json",
            "item/CrazyBastard; Exotic Weapons and Items.json",
            "subclass/Alexander Smith; The Spellscarred Sorcerous Origin.json",
        ],
        "Its subspecies replaces a trait in a way that isn't supported.": [
            "collection/Benevolent Evil; The Elements and Beyond.json",
            "collection/Black Pudding Press; HippocampersCompleteCookbook.json",
            "collection/Kobold Press; Tome of Heroes.json",
            "collection/Ross Hardy; Kunio's Guide to Seigai.json",
            "collection/Walrock Homebrew; Lera!.json",
            "creature/SilentSoren; Raimdelle Codex Asgard.json",
            "race/DanDWiki; Kitsune, 6th Variant.json",
            "race/dmblc; The Mimiga Race.json",
        ],
    ]

    /// Whether each kind of content knows a key.
    static let knownKeys: [String: @Sendable (String) -> Bool] = [
        "action": { Action.Rules.CodingKeys(stringValue: $0) != nil },
        "adventure": { Adventure.CodingKeys(stringValue: $0) != nil },
        "background": { Background.CodingKeys(stringValue: $0) != nil },
        "baseitem": { Item.CodingKeys(stringValue: $0) != nil },
        "book": { Book.CodingKeys(stringValue: $0) != nil },
        "boon": { Boon.CodingKeys(stringValue: $0) != nil },
        "card": { Card.CodingKeys(stringValue: $0) != nil },
        "charoption": { CharacterOption.CodingKeys(stringValue: $0) != nil },
        "class": { CharacterClass.CodingKeys(stringValue: $0) != nil },
        "classFeature": { ClassFeature.CodingKeys(stringValue: $0) != nil },
        "condition": { Condition.Rules.CodingKeys(stringValue: $0) != nil },
        "cult": { Cult.CodingKeys(stringValue: $0) != nil },
        "deck": { Deck.CodingKeys(stringValue: $0) != nil },
        "deity": { Deity.CodingKeys(stringValue: $0) != nil },
        "disease": { Disease.Rules.CodingKeys(stringValue: $0) != nil },
        "encounter": { EncounterTableGroup.CodingKeys(stringValue: $0) != nil },
        "facility": { BastionFacility.CodingKeys(stringValue: $0) != nil },
        "feat": { Feat.CodingKeys(stringValue: $0) != nil },
        "hazard": { Hazard.CodingKeys(stringValue: $0) != nil },
        "item": { Item.CodingKeys(stringValue: $0) != nil },
        "itemEntry": { ItemEntry.CodingKeys(stringValue: $0) != nil },
        "itemGroup": { Item.CodingKeys(stringValue: $0) != nil },
        "itemMastery": { ItemMastery.Rules.CodingKeys(stringValue: $0) != nil },
        "itemProperty": { ItemProperty.Rules.CodingKeys(stringValue: $0) != nil },
        "itemType": { ItemType.Rules.CodingKeys(stringValue: $0) != nil },
        "itemTypeAdditionalEntries": { ItemType.AdditionalRules.CodingKeys(stringValue: $0) != nil },
        "language": { Language.Rules.CodingKeys(stringValue: $0) != nil },
        "legendaryGroup": { LegendaryGroup.CodingKeys(stringValue: $0) != nil },
        "magicvariant": { MagicVariant.CodingKeys(stringValue: $0) != nil },
        "monster": { Creature.CodingKeys(stringValue: $0) != nil },
        "name": { NameTableGroup.CodingKeys(stringValue: $0) != nil },
        "object": { Object.CodingKeys(stringValue: $0) != nil },
        "optionalfeature": { OptionalFeature.CodingKeys(stringValue: $0) != nil },
        "psionic": { Psionic.CodingKeys(stringValue: $0) != nil },
        "race": { Species.CodingKeys(stringValue: $0) != nil },
        "recipe": { Recipe.CodingKeys(stringValue: $0) != nil },
        "reward": { Reward.CodingKeys(stringValue: $0) != nil },
        "sense": { Sense.Rules.CodingKeys(stringValue: $0) != nil },
        "skill": { Skill.Rules.CodingKeys(stringValue: $0) != nil },
        "spell": { Spell.CodingKeys(stringValue: $0) != nil },
        "status": { Status.Rules.CodingKeys(stringValue: $0) != nil },
        "subclass": { Subclass.CodingKeys(stringValue: $0) != nil },
        "subclassFeature": { SubclassFeature.CodingKeys(stringValue: $0) != nil },
        "subrace": { Subspecies.CodingKeys(stringValue: $0) != nil },
        "trap": { Trap.CodingKeys(stringValue: $0) != nil },
        "variantrule": { Rule.CodingKeys(stringValue: $0) != nil },
        "vehicleUpgrade": { VehicleUpgrade.CodingKeys(stringValue: $0) != nil },
        // The rest of a table's keys are those of the entry it holds.
        "table": { Table.CodingKeys(stringValue: $0) != nil || Entry.CodingKeys(stringValue: $0) != nil },
        "vehicle": { key in
            // Each kind of vehicle has the keys of the type that describes it, besides those of any vehicle.
            Vehicle.CodingKeys(stringValue: key) != nil
                || Vehicle.ElementalAirship.CodingKeys(stringValue: key) != nil
                || Vehicle.InfernalWarMachine.CodingKeys(stringValue: key) != nil
                || Vehicle.Ship.CodingKeys(stringValue: key) != nil
                || Vehicle.Spelljammer.CodingKeys(stringValue: key) != nil
                || Creature.CodingKeys(stringValue: key) != nil
                || Object.CodingKeys(stringValue: key) != nil
        },
    ]

    /// Keys that homebrew has, and the library is known not to handle yet.
    ///
    /// Remove a key from here when implementing it.
    static let unhandledKeys: [String: Set<String>] = [
        "baseitem": ["currencyConversion"],
        "condition": ["color"],
        "disease": ["color"],
        "feat": ["itemMasteries"],
        "item": ["acSpecial", "currencyConversion"],
        "itemGroup": ["acSpecial", "currencyConversion"],
        "itemProperty": ["entriesTemplate"],
        "itemType": ["entriesTemplate"],
        // A variant's rarity is that of the item it makes, so one beside it does nothing.
        "magicvariant": ["rarity"],
        "monster": ["_isCopy", "tokenHref3d", "tokenUrl"],
        "object": ["tokenHref"],
        "race": ["creatureTypesEntry", "soundClip", "speedEntry", "startingEquipment"],
        "spell": ["backgrounds", "classes", "feats", "groups", "optionalfeatures", "races", "roll20Spell"],
        "subrace": ["soundClip", "speedEntry", "startingEquipment"],
        "table": ["parentEntity"],
        "vehicle": ["tokenUrl"],
    ]

    /// Returns the homebrew files, by their paths in the repository.
    static func files() throws -> [String: URL] {
        let directory = try #require(Self.directory)
        let contents = try FileManager.default.contentsOfDirectory(at: directory, includingPropertiesForKeys: nil)
        // Folders whose names start with an underscore hold the tools of the repository.
        let folders = contents.filter { url in
            url.hasDirectoryPath && !url.lastPathComponent.hasPrefix("_") && !url.lastPathComponent.hasPrefix(".")
        }
        return try folders.reduce(into: [:]) { files, folder in
            for url in try FileManager.default.contentsOfDirectory(at: folder, includingPropertiesForKeys: nil)
                where url.pathExtension == "json"
            {
                files["\(folder.lastPathComponent)/\(url.lastPathComponent)"] = url
            }
        }
    }

    /// Returns a configuration that holds the content of the books.
    static func publishedConfiguration() throws -> Homebrew.DecodingConfiguration {
        func add<Container: ContentContainer>(
            _ containers: [URL: Container],
            to configuration: inout Homebrew.DecodingConfiguration,
        ) {
            for container in containers.values {
                for collection in Container.collections {
                    Homebrew.addParents(
                        collection.content(of: container),
                        of: collection.entity,
                        to: &configuration,
                    )
                }
            }
        }

        func addCopyable<Container: CopyableContentContainer>(
            _: Container.Type,
            to configuration: inout Homebrew.DecodingConfiguration,
        ) throws {
            try add(DataTests.decodeResolvingCopies(Container.self), to: &configuration)
        }

        var configuration = Homebrew.emptyConfiguration(editions: DataTests.editions)
        let templates = try DataTests.creatureTemplates()
        configuration.creatures.creatures.templates = Dictionary(
            templates.templates.map { ($0.uid, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        configuration.legendaryGroups.templates = Dictionary(
            templates.legendaryGroupTemplates.map { ($0.uid, $0) },
            uniquingKeysWith: { first, _ in first },
        )
        try add(DataTests.bestiaries(), to: &configuration)
        try add(DataTests.legendaryGroups(), to: &configuration)
        for container in DataTests.copyableContainers {
            try addCopyable(container, to: &configuration)
        }
        for url in try DataTests.urls(of: BaseItems.self) {
            try add([url: DataTests.decode(BaseItems.self, at: url)], to: &configuration)
        }
        return configuration
    }

    @Test
    func `Decode every homebrew file`() throws {
        var configuration = try Self.publishedConfiguration()
        var pending = try Self.files()
        #expect(!pending.isEmpty)
        var failures: [String: any Error] = [:]

        // A file may copy the content of another, so each that needs more is tried again after the rest.
        while !pending.isEmpty {
            var unresolved: [String: any Error] = [:]
            for (path, url) in pending.sorted(by: { $0.key < $1.key }) {
                do {
                    let homebrew = try JSONDecoder().decode(
                        Homebrew.self,
                        from: Data(contentsOf: url),
                        configuration: configuration,
                    )
                    homebrew.addParents(to: &configuration)
                } catch let error as UnresolvedCopiesError {
                    unresolved[path] = error
                } catch {
                    failures[path] = error
                }
            }
            guard unresolved.count < pending.count else {
                failures.merge(unresolved) { first, _ in first }
                break
            }
            pending = pending.filter { unresolved[$0.key] != nil }
        }

        let knownFailures = Self.knownFailures.values.reduce(into: Set()) { $0.formUnion($1) }
        for (path, error) in failures.sorted(by: { $0.key < $1.key }) where !knownFailures.contains(path) {
            Issue.record(error, "\(path)")
        }
        #expect(knownFailures.subtracting(failures.keys) == [], "These decode now")
        #expect(!knownFailures.contains("adventure/Mr.Rhexx; Sands of Doom.json"))
    }

    @Test
    func `Keys of all content are known`() throws {
        var unknownKeys: [String: Set<String>] = [:]
        for url in try Self.files().values {
            let json = try JSONSerialization.jsonObject(with: Data(contentsOf: url))
            for (kind, isKnown) in Self.knownKeys {
                let contents = (json as? [String: Any])?[kind] as? [[String: Any]] ?? []
                // Fluff and the data of Foundry aren't decoded yet, whatever the kind.
                let keys = contents.flatMap(\.keys).filter { key in
                    !isKnown(key) && key != "fluff" && !key.hasPrefix("foundry")
                }
                if !keys.isEmpty { unknownKeys[kind, default: []].formUnion(keys) }
            }
        }
        #expect(unknownKeys == Self.unhandledKeys)
    }
}
