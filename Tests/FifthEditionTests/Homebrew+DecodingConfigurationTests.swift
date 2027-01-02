//
//  Homebrew+DecodingConfigurationTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct HomebrewDecodingConfigurationTests {
    /// Creature that a copy needs.
    static let goblin = Creature(name: "Goblin", source: "MM", passivePerception: .passive(9))

    /// Spell that a copy needs.
    static let fireball = Spell(
        name: "Fireball",
        source: "PHB",
        level: 3,
        school: .evocation,
        castingTime: [ActivationTime(.action, number: 1)],
        range: EffectRange(.point, distance: .feet(150)),
        duration: [EffectDuration(.instant)],
        entries: ["Everything explodes."],
    )

    /// Homebrew with a copy of each of them.
    static let data = Data(#"""
    {
        "_meta": {
            "sources": [{"json": "HB", "abbreviation": "HB", "full": "Homebrew", "version": "1.0"}],
            "dateAdded": 1763070112,
            "dateLastModified": 1773323977,
            "edition": "one"
        },
        "monster": [
            {"name": "Bigger Goblin", "source": "HB", "_copy": {"name": "Goblin", "source": "MM"}},
            {"name": "Biggest Goblin", "source": "HB", "_copy": {"name": "Bigger Goblin", "source": "HB"}}
        ],
        "spell": [
            {"name": "Bigger Fireball", "source": "HB", "level": 9, "_copy": {"name": "Fireball", "source": "PHB"}}
        ]
    }
    """#.utf8)

    /// Returns homebrew with some content.
    /// - Parameter content: Keys and values of the content.
    /// - Returns: Data of the homebrew.
    static func data(_ content: String) -> Data {
        Data(#"""
        {
            "_meta": {
                "sources": [{"json": "HB", "abbreviation": "HB", "full": "Homebrew", "version": "1.0"}],
                "dateAdded": 1763070112,
                "dateLastModified": 1773323977,
                "edition": "one"
            },
            \#(content)
        }
        """#.utf8)
    }

    @Test
    func `Missing parents are listed by kind`() {
        #expect(throws: UnresolvedCopiesError([.creature: ["Goblin|MM"], .spell: ["Fireball|PHB"]])) {
            try JSONDecoder().decode(
                Homebrew.self,
                from: Self.data,
                configuration: Homebrew.DecodingConfiguration(),
            )
        }
    }

    @Test
    func `Copies are resolved with parents from other files`() throws {
        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: Self.data,
            configuration: Homebrew.DecodingConfiguration(
                creatures: .init(
                    creatures: CopyDecodingConfiguration([Self.goblin.uid: Self.goblin], editions: [:]),
                ),
                spells: .init(spells: CopyDecodingConfiguration([Self.fireball.uid: Self.fireball], editions: [:])),
            ),
        )
        #expect(homebrew.creatures.map(\.name) == ["Bigger Goblin", "Biggest Goblin"])
        #expect(homebrew.creatures.map(\.passivePerception) == [.passive(9), .passive(9)])
        #expect(homebrew.spells.map(\.level) == [9])
        #expect(homebrew.spells.map(\.entries) == [Self.fireball.entries])
    }

    @Test
    func `Copies of classes, subclasses, and subclass features`() throws {
        let data = Self.data(#"""
        "class": [
            {"name": "Bigger Barbarian", "source": "HB", "_copy": {"name": "Barbarian", "source": "XPHB"}}
        ],
        "subclass": [
            {
                "name": "Path of the Bigger Berserker",
                "shortName": "Bigger Berserker",
                "source": "HB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "_copy": {
                    "name": "Path of the Berserker",
                    "shortName": "Berserker",
                    "source": "XPHB",
                    "className": "Barbarian",
                    "classSource": "XPHB"
                }
            }
        ],
        "subclassFeature": [
            {
                "name": "Bigger Frenzy",
                "source": "HB",
                "className": "Barbarian",
                "classSource": "XPHB",
                "subclassShortName": "Bigger Berserker",
                "subclassSource": "HB",
                "level": 3,
                "_copy": {
                    "name": "Frenzy",
                    "source": "XPHB",
                    "className": "Barbarian",
                    "classSource": "XPHB",
                    "subclassShortName": "Berserker",
                    "subclassSource": "XPHB",
                    "level": 3
                }
            }
        ]
        """#)
        let barbarian = CharacterClass(name: "Barbarian", source: "XPHB", hitDie: .d12)
        let berserker = Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "XPHB",
            characterClass: "Barbarian|XPHB",
            features: ["Frenzy|Barbarian|XPHB|Berserker|XPHB|3"],
        )
        let frenzy = SubclassFeature(
            name: "Frenzy",
            source: "XPHB",
            subclass: "Berserker|Barbarian|XPHB|XPHB",
            level: 3,
            entries: ["You deal extra damage."],
        )
        #expect(throws: UnresolvedCopiesError.self) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(classes: .init(
                classes: CopyDecodingConfiguration([barbarian.uid: barbarian], editions: [:]),
                subclasses: CopyDecodingConfiguration([berserker.identifier: berserker], editions: [:]),
                classFeatures: CopyDecodingConfiguration(editions: [:]),
                subclassFeatures: CopyDecodingConfiguration([frenzy.identifier: frenzy], editions: [:]),
            )),
        )
        #expect(homebrew.classes.map(\.hitDie) == [.d12])
        #expect(homebrew.subclasses.map(\.features) == [berserker.features])
        #expect(homebrew.subclassFeatures.map(\.entries) == [frenzy.entries])
    }

    @Test
    func `Copies of cults, boons, and deities`() throws {
        let data = Self.data(#"""
        "cult": [{"name": "Bigger Cult", "source": "HB", "_copy": {"name": "Cult", "source": "MTF"}}],
        "boon": [{"name": "Bigger Boon", "source": "HB", "_copy": {"name": "Boon", "source": "MTF"}}],
        "deity": [
            {
                "name": "Bigger Tyr",
                "pantheon": "Norse",
                "source": "HB",
                "_copy": {"name": "Tyr", "pantheon": "Norse", "source": "PHB"}
            }
        ]
        """#)
        let cult = Cult(name: "Cult", source: "MTF", entries: ["Everything burns."])
        let boon = Boon(name: "Boon", source: "MTF", type: .demonic, entries: ["Everything still burns."])
        let deity = Deity(name: "Tyr", title: "God of Justice", source: "PHB", pantheon: .norse)
        #expect(throws: UnresolvedCopiesError([.cult: ["Cult|MTF"], .boon: ["Boon|MTF"], .deity: ["Tyr|PHB"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(
                cultsAndBoons: .init(
                    cults: CopyDecodingConfiguration(["Cult|MTF": cult], editions: [:]),
                    boons: CopyDecodingConfiguration(["Boon|MTF": boon], editions: [:]),
                ),
                deities: CopyDecodingConfiguration([deity.identifier: deity], editions: [:]),
            ),
        )
        #expect(homebrew.cults.map(\.entries) == [cult.entries])
        #expect(homebrew.boons.map(\.type) == [.demonic])
        #expect(homebrew.deities.map(\.title) == ["God of Justice"])
    }

    @Test
    func `Copies of psionics and bastion facilities`() throws {
        let data = Self.data(#"""
        "psionic": [
            {
                "name": "Lighthouse",
                "source": "HB",
                "_copy": {"name": "Beacon", "source": "UATheMysticClass"}
            }
        ],
        "facility": [
            {
                "name": "Dormitory",
                "source": "HB",
                "_copy": {"name": "Bedroom", "source": "XDMG"}
            }
        ]
        """#)
        let beacon = Psionic(name: "Beacon", source: "UATheMysticClass", type: .talent)
        let bedroom = BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: ["Somewhere to sleep."])
        #expect(throws: UnresolvedCopiesError([
            .psionic: ["Beacon|UATheMysticClass"],
            .bastionFacility: ["Bedroom|XDMG"],
        ])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(
                psionics: CopyDecodingConfiguration([beacon.uid: beacon], editions: [:]),
                facilities: .init(
                    facilities: CopyDecodingConfiguration([bedroom.uid: bedroom], editions: [:]),
                ),
            ),
        )
        #expect(homebrew.psionics.map(\.type) == [.talent])
        #expect(homebrew.facilities.map(\.entries) == [bedroom.entries])
    }

    @Test
    func `Copies of recipes and rewards`() throws {
        let data = Self.data(#"""
        "recipe": [
            {
                "name": "Rustier Rations",
                "source": "HB",
                "_copy": {"name": "Iron Rations", "source": "HF"}
            }
        ],
        "reward": [
            {
                "name": "Charm of Falling",
                "source": "HB",
                "_copy": {"name": "Charm of Feather Falling", "source": "DMG"}
            }
        ]
        """#)
        let rations = Recipe(name: "Iron Rations", source: "HF", ingredients: ["Hardtack"], instructions: ["Chew."])
        let charm = Reward(name: "Charm of Feather Falling", source: "DMG", type: .charm, entries: ["You fall."])
        #expect(throws: UnresolvedCopiesError([
            .recipe: ["Iron Rations|HF"],
            .reward: ["Charm of Feather Falling|DMG"],
        ])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(
                recipes: .init(recipes: CopyDecodingConfiguration([rations.uid: rations], editions: [:])),
                rewards: .init(rewards: CopyDecodingConfiguration([charm.uid: charm], editions: [:])),
            ),
        )
        #expect(homebrew.recipes.map(\.instructions) == [rations.instructions])
        #expect(homebrew.rewards.map(\.type) == [.charm])
    }

    @Test
    func `Copies of objects`() throws {
        let data = Self.data(#"""
        "object": [{"name": "Keg", "source": "HB", "_copy": {"name": "Barrel", "source": "HF"}}]
        """#)
        let barrel = Object(name: "Barrel", source: "HF", type: .generic, entries: ["It rolls."])
        #expect(throws: UnresolvedCopiesError([.object: ["Barrel|HF"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(
                objects: .init(objects: CopyDecodingConfiguration([barrel.uid: barrel], editions: [:])),
            ),
        )
        #expect(homebrew.objects.map(\.entries) == [barrel.entries])
    }

    @Test
    func `Copies of vehicles and their upgrades`() throws {
        let data = Self.data(#"""
        "vehicle": [{"name": "Galleon", "source": "HB", "_copy": {"name": "Galley", "source": "HF"}}],
        "vehicleUpgrade": [
            {"name": "Smoother Sails", "source": "HB", "_copy": {"name": "Smooth Sails", "source": "HF"}}
        ]
        """#)
        let galley = Vehicle.ship(.init(name: "Galley", source: "HF", size: .gargantuan))
        let sails = VehicleUpgrade(name: "Smooth Sails", source: "HF", types: [.shipMovement], entries: ["Faster."])
        #expect(throws: UnresolvedCopiesError([
            .vehicle: ["Galley|HF"],
            .vehicleUpgrade: ["Smooth Sails|HF"],
        ])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.DecodingConfiguration()
        Vehicles(vehicles: [galley], upgrades: [sails]).addParents(to: &configuration.vehicles)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.vehicles.map(\.copyOf) == [galley.uid])
        #expect(homebrew.vehicleUpgrades.map(\.types) == [[.shipMovement]])
    }

    @Test
    func `Copies of decks and cards`() throws {
        let data = Self.data(#"""
        "deck": [{"name": "Shuffled Deck", "source": "HB", "_copy": {"name": "Tarokka Deck", "source": "CoS"}}],
        "card": [
            {
                "name": "Moon",
                "source": "HB",
                "set": "Shuffled Deck",
                "_copy": {"name": "Sun", "source": "DMG", "set": "Deck of Many Things"}
            }
        ]
        """#)
        let deck = Deck(name: "Tarokka Deck", source: "CoS", cards: ["Abjurer|Tarokka Deck|CoS"])
        let card = Card(name: "Sun", source: "DMG", set: "Deck of Many Things", entries: ["It is bright."])
        #expect(throws: UnresolvedCopiesError([.deck: ["Tarokka Deck|CoS"], .card: ["Sun|DMG"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        let homebrew = try JSONDecoder().decode(
            Homebrew.self,
            from: data,
            configuration: Homebrew.DecodingConfiguration(
                decks: .init(
                    decks: CopyDecodingConfiguration([deck.uid: deck], editions: [:]),
                    cards: CopyDecodingConfiguration([card.identifier: card], editions: [:]),
                ),
            ),
        )
        #expect(homebrew.decks.map(\.cards) == [deck.cards])
        #expect(homebrew.cards.map(\.entries) == [card.entries])
    }

    @Test
    func `Containers add their content to the configuration of its kind`() {
        let bedroom = BastionFacility(name: "Bedroom", source: "XDMG", type: .basic, entries: ["Somewhere to sleep."])
        let rations = Recipe(name: "Iron Rations", source: "HF", ingredients: ["Hardtack"], instructions: ["Chew."])
        let charm = Reward(name: "Charm of Feather Falling", source: "DMG", type: .charm, entries: ["You fall."])
        var configuration = Homebrew.DecodingConfiguration()
        BastionFacilities(facilities: [bedroom]).addParents(to: &configuration.facilities)
        Recipes(recipes: [rations]).addParents(to: &configuration.recipes)
        Rewards(rewards: [charm]).addParents(to: &configuration.rewards)
        #expect(configuration.facilities.facilities.parents == [bedroom.uid: bedroom])
        #expect(configuration.recipes.recipes.parents == [rations.uid: rations])
        #expect(configuration.rewards.rewards.parents == [charm.uid: charm])
    }

    @Test
    func `Content is added to the parents of its kind`() {
        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([Self.goblin], of: .creature, to: &configuration)
        Homebrew.addParents([Self.fireball], of: .spell, to: &configuration)
        #expect(configuration == Homebrew.DecodingConfiguration(
            creatures: .init(creatures: CopyDecodingConfiguration([Self.goblin.uid: Self.goblin], editions: [:])),
            spells: .init(spells: CopyDecodingConfiguration([Self.fireball.uid: Self.fireball], editions: [:])),
        ))
    }

    @Test
    func `Copies are resolved with parents from other homebrew`() throws {
        let other = try JSONDecoder().decode(Homebrew.self, from: Self.data(#"""
        "monster": [{"name": "Goblin", "source": "MM", "passive": 9}],
        "spell": [
            {
                "name": "Fireball",
                "source": "PHB",
                "level": 3,
                "school": "V",
                "time": [{"number": 1, "unit": "action"}],
                "range": {"type": "point", "distance": {"type": "feet", "amount": 150}},
                "components": {"v": true},
                "duration": [{"type": "instant"}],
                "entries": ["Everything explodes."]
            }
        ]
        """#), configuration: Homebrew.emptyConfiguration())
        var configuration = Homebrew.emptyConfiguration()
        other.addParents(to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: Self.data, configuration: configuration)
        #expect(homebrew.creatures.map(\.name) == ["Bigger Goblin", "Biggest Goblin"])
        #expect(homebrew.spells.map(\.level) == [9])
    }

    @Test
    func `Copies and versions of legendary groups, with a template`() throws {
        let data = Self.data(#"""
        "legendaryGroup": [
            {
                "name": "Bigger Lich",
                "source": "HB",
                "_copy": {"name": "Lich", "source": "MM", "_templates": [{"name": "Angry", "source": "HB"}]}
            }
        ]
        """#)
        let lich = LegendaryGroup("Lich", source: "MM", lairActions: ["The dead rise."])
        let template = LegendaryGroupTemplate(
            "Angry",
            source: "HB",
            changes: .init(lairActions: [.append(["They are cross."])]),
        )
        #expect(throws: UnresolvedCopiesError([.legendaryGroup: ["Lich|MM"]], templates: ["Angry|HB"])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        configuration.legendaryGroups.templates = [template.uid: template]
        Homebrew.addParents([lich], of: .legendaryGroup, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.legendaryGroups.map(\.lairActions) == [["The dead rise.", "They are cross."]])
    }

    @Test
    func `Copies of items, groups of them, and mundane ones`() throws {
        let data = Self.data(#"""
        "item": [{"name": "Bigger Rope", "source": "HB", "_copy": {"name": "Rope", "source": "PHB"}}],
        "itemGroup": [{"name": "Bigger Ropes", "source": "HB", "_copy": {"name": "Ropes", "source": "PHB"}}],
        "baseitem": [{"name": "Bigger Dagger", "source": "HB", "_copy": {"name": "Dagger", "source": "PHB"}}]
        """#)
        let rope = Item(name: "Rope", source: "PHB", entries: ["It is long."])
        let ropes = Item(name: "Ropes", source: "PHB", entries: ["They are long."])
        let dagger = Item(name: "Dagger", source: "PHB", entries: ["It is short."])
        #expect(throws: UnresolvedCopiesError([
            .baseItem: ["Dagger|PHB"],
            .item: ["Rope|PHB"],
            .itemGroup: ["Ropes|PHB"],
        ])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([rope], of: .item, to: &configuration)
        Homebrew.addParents([ropes], of: .itemGroup, to: &configuration)
        Homebrew.addParents([dagger], of: .baseItem, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.items.map(\.entries) == [rope.entries])
        #expect(homebrew.itemGroups.map(\.entries) == [ropes.entries])
        #expect(homebrew.baseItems.map(\.entries) == [dagger.entries])
    }

    @Test
    func `Copies of magic variants`() throws {
        let data = Self.data(#"""
        "magicvariant": [
            {"name": "+4 Shield", "source": "HB", "_copy": {"name": "+3 Shield", "source": "DMG"}}
        ]
        """#)
        let shield = MagicVariant(
            requirements: [.init(type: Sourced(.shield))],
            inherited: Item(name: "+3 Shield", source: "DMG", rarity: .veryRare),
        )
        #expect(throws: UnresolvedCopiesError([.magicVariant: ["+3 Shield|DMG"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([shield], of: .magicVariant, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.magicVariants.map(\.requirements) == [shield.requirements])
        #expect(homebrew.magicVariants.map(\.inherited.rarity) == [.veryRare])
    }

    @Test
    func `Copies of backgrounds`() throws {
        let data = Self.data(#"""
        "background": [{"name": "Bigger Acolyte", "source": "HB", "_copy": {"name": "Acolyte", "source": "PHB"}}]
        """#)
        let acolyte = Background(name: "Acolyte", source: "PHB", entries: ["You served in a temple."])
        #expect(throws: UnresolvedCopiesError([.background: ["Acolyte|PHB"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([acolyte], of: .background, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.backgrounds.map(\.entries) == [acolyte.entries])
    }

    @Test
    func `Copies and versions of feats`() throws {
        let data = Self.data(#"""
        "feat": [
            {"name": "Bigger Alert", "source": "HB", "_copy": {"name": "Alert", "source": "XPHB"}},
            {
                "name": "Loud",
                "source": "HB",
                "entries": ["You are loud."],
                "_versions": [{"name": "Loud (Louder)", "source": "HB"}]
            }
        ]
        """#)
        let alert = Feat(name: "Alert", source: "XPHB", entries: ["Did you hear that?"])
        #expect(throws: UnresolvedCopiesError([.feat: ["Alert|XPHB"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([alert], of: .feat, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.feats.map(\.name) == ["Bigger Alert", "Loud", "Loud (Louder)"])
        #expect(homebrew.feats.map(\.entries) == [alert.entries, ["You are loud."], ["You are loud."]])
    }

    @Test
    func `Copies of species and subspecies, and versions of both`() throws {
        let data = Self.data(#"""
        "race": [
            {"name": "Bigger Orc", "source": "HB", "_copy": {"name": "Orc", "source": "VGM"}},
            {
                "name": "Sandfolk",
                "source": "HB",
                "entries": ["You are sand."],
                "_versions": [{"name": "Sandfolk (Wet)", "source": "HB"}]
            }
        ],
        "subrace": [
            {
                "name": "Dune",
                "source": "HB",
                "raceName": "Dwarf",
                "raceSource": "PHB",
                "entries": ["You dig sideways."],
                "_versions": [{"name": "Dwarf (Dune; Wet)", "source": "HB"}]
            },
            {
                "name": "Bigger Hill",
                "source": "HB",
                "raceName": "Dwarf",
                "raceSource": "PHB",
                "_copy": {"name": "Hill", "source": "PHB", "raceName": "Dwarf", "raceSource": "PHB"}
            }
        ]
        """#)
        let dwarf = Species(name: "Dwarf", source: "PHB", entries: ["You dig down."])
        let hill = Subspecies(name: "Hill", species: "Dwarf|PHB", source: "PHB", entries: ["You are wise."])
        let orc = Species(name: "Orc", source: "VGM", entries: ["You are strong."])
        #expect(throws: UnresolvedCopiesError([.species: ["Dwarf|PHB", "Orc|VGM"], .subspecies: ["Hill|PHB"]])) {
            try JSONDecoder().decode(Homebrew.self, from: data, configuration: Homebrew.DecodingConfiguration())
        }

        var configuration = Homebrew.emptyConfiguration()
        Homebrew.addParents([dwarf, orc], of: .species, to: &configuration)
        Homebrew.addParents([hill], of: .subspecies, to: &configuration)
        let homebrew = try JSONDecoder().decode(Homebrew.self, from: data, configuration: configuration)
        #expect(homebrew.species.map(\.name) == ["Bigger Orc", "Sandfolk", "Sandfolk (Wet)", "Dwarf (Dune; Wet)"])
        #expect(homebrew.species.map(\.edition) == [.modern, .modern, .modern, .modern])
        #expect(homebrew.subspecies.map(\.entries) == [["You dig sideways."], hill.entries])
    }
}
