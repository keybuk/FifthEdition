//
//  Classes+CodableTests.swift
//  FifthEditionTests
//
//  Created by Scott James Remnant on 12/29/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ClassesCodableTests {
    @Test
    func `Classes with their subclasses, features and fluff`() throws {
        try testCodable(
            json: """
            {
                "class": [
                    {
                        "name": "Barbarian",
                        "source": "XPHB",
                        "classFeatures": [
                            "Rage|Barbarian|XPHB|1"
                        ]
                    }
                ],
                "subclass": [
                    {
                        "name": "Path of the Berserker",
                        "shortName": "Berserker",
                        "source": "XPHB",
                        "className": "Barbarian",
                        "classSource": "XPHB",
                        "subclassFeatures": [
                            "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"
                        ]
                    }
                ],
                "classFeature": [
                    {
                        "name": "Rage",
                        "source": "XPHB",
                        "className": "Barbarian",
                        "classSource": "XPHB",
                        "level": 1,
                        "entries": []
                    }
                ],
                "subclassFeature": [
                    {
                        "name": "Frenzy",
                        "source": "XPHB",
                        "className": "Barbarian",
                        "classSource": "XPHB",
                        "subclassShortName": "Berserker",
                        "subclassSource": "XPHB",
                        "level": 3,
                        "entries": []
                    }
                ],
                "classFluff": [
                    {
                        "name": "Barbarian",
                        "source": "XPHB",
                        "entries": [
                            "Barbarians are angry."
                        ]
                    }
                ],
                "subclassFluff": [
                    {
                        "name": "Path of the Berserker",
                        "shortName": "Berserker",
                        "source": "XPHB",
                        "className": "Barbarian",
                        "classSource": "XPHB",
                        "entries": [
                            "Berserkers are angrier."
                        ]
                    }
                ]
            }
            """,
            value: Classes(
                classes: [CharacterClass(name: "Barbarian", source: "XPHB", features: ["Rage|Barbarian|XPHB|1"])],
                subclasses: [
                    Subclass(
                        name: "Path of the Berserker",
                        shortName: "Berserker",
                        source: "XPHB",
                        characterClass: "Barbarian|XPHB",
                        features: ["Frenzy|Barbarian|XPHB|Berserker|XPHB|3"],
                    ),
                ],
                classFeatures: [
                    ClassFeature(name: "Rage", source: "XPHB", characterClass: "Barbarian|XPHB", level: 1),
                ],
                subclassFeatures: [
                    SubclassFeature(
                        name: "Frenzy",
                        source: "XPHB",
                        subclass: "Berserker|Barbarian|XPHB|XPHB",
                        level: 3,
                    ),
                ],
                classFluff: [Fluff(name: "Barbarian", source: "XPHB", entries: ["Barbarians are angry."])],
                subclassFluff: [
                    Fluff(
                        name: "Path of the Berserker",
                        shortName: "Berserker",
                        source: "XPHB",
                        parent: "Barbarian|XPHB",
                        entries: ["Berserkers are angrier."],
                    ),
                ],
            ),
        )
    }

    @Test
    func `Copies of subclasses that share a name start from their own parents`() throws {
        let json = #"""
        {
            "subclass": [
                {
                    "name": "Path of the Berserker",
                    "shortName": "Berserker",
                    "source": "PHB",
                    "className": "Barbarian",
                    "classSource": "XPHB",
                    "_copy": {
                        "name": "Path of the Berserker",
                        "shortName": "Berserker",
                        "source": "PHB",
                        "className": "Barbarian",
                        "classSource": "PHB"
                    }
                }
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.subclass: ["Berserker|PHB"]])) {
            try JSONDecoder().decode(Classes.self, from: data, configuration: Classes.emptyConfiguration(editions: [:]))
        }

        let parent = Subclass(
            name: "Path of the Berserker",
            shortName: "Berserker",
            source: "PHB",
            characterClass: "Barbarian|PHB",
            features: ["Frenzy|Barbarian||Berserker||3"],
        )
        var configuration = Classes.emptyConfiguration(editions: [:])
        Classes(subclasses: [parent]).addParents(to: &configuration)
        let classes = try JSONDecoder().decode(Classes.self, from: data, configuration: configuration)
        #expect(classes.subclasses.map(\.characterClass) == ["Barbarian|XPHB"])
        #expect(classes.subclasses.map(\.features) == [parent.features])
    }

    @Test
    func `Copy of fluff about a subclass starts from that of the same class`() throws {
        let json = #"""
        {
            "subclassFluff": [
                {
                    "name": "Path of the Berserker",
                    "shortName": "Berserker",
                    "source": "XPHB",
                    "className": "Barbarian",
                    "classSource": "XPHB",
                    "_copy": {
                        "name": "Path of the Berserker",
                        "shortName": "Berserker",
                        "source": "PHB",
                        "className": "Barbarian",
                        "classSource": "PHB"
                    }
                }
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.subclassFluff: ["Berserker|PHB"]])) {
            try JSONDecoder().decode(Classes.self, from: data, configuration: Classes.emptyConfiguration(editions: [:]))
        }

        let parents: [Fluff<Subclass>] = ["Bard", "Barbarian"].map { name in
            Fluff(
                name: "Berserker",
                shortName: "Berserker",
                source: "PHB",
                parent: UID(name, source: "PHB"),
                entries: [.string(name)],
            )
        }
        var configuration = Classes.emptyConfiguration(editions: [:])
        Classes(subclassFluff: parents).addParents(to: &configuration)
        let classes = try JSONDecoder().decode(Classes.self, from: data, configuration: configuration)
        #expect(classes.subclassFluff.map(\.parent) == ["Barbarian|XPHB"])
        #expect(classes.subclassFluff.map(\.entries) == [["Barbarian"]])
    }

    @Test
    func `Subclass that uses the fluff of another has fluff of its own`() throws {
        let json = #"""
        {
            "subclass": [
                {
                    "name": "Path of the Berserker",
                    "shortName": "Berserker",
                    "source": "XPHB",
                    "className": "Barbarian",
                    "classSource": "XPHB",
                    "fluff": {
                        "_subclassFluff": {
                            "name": "Path of the Berserker",
                            "shortName": "Berserker",
                            "source": "PHB",
                            "className": "Barbarian",
                            "classSource": "PHB"
                        }
                    }
                }
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.subclassFluff: ["Berserker|PHB"]])) {
            try JSONDecoder().decode(Classes.self, from: data, configuration: Classes.emptyConfiguration(editions: [:]))
        }

        var configuration = Classes.emptyConfiguration(editions: [:])
        Classes(subclassFluff: [
            Fluff(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "PHB",
                parent: "Barbarian|PHB",
                entries: ["Berserkers are angrier."],
            ),
        ]).addParents(to: &configuration)
        let classes = try JSONDecoder().decode(Classes.self, from: data, configuration: configuration)
        #expect(classes.subclasses.map(\.hasFluff) == [true])
        #expect(classes.subclasses.map(\.hasFluffImages) == [false])
        #expect(classes.subclassFluff == [
            Fluff(
                name: "Path of the Berserker",
                shortName: "Berserker",
                source: "XPHB",
                copyOf: "Berserker|Barbarian|PHB|PHB",
                parent: "Barbarian|XPHB",
                entries: ["Berserkers are angrier."],
            ),
        ])
    }

    @Test
    func `Copy of a class feature starts from the feature of its level`() throws {
        let json = #"""
        {
            "classFeature": [
                {
                    "name": "Ability Score Improvement",
                    "source": "HB",
                    "className": "Berserker",
                    "classSource": "HB",
                    "level": 4,
                    "_copy": {
                        "name": "Ability Score Improvement",
                        "source": "XPHB",
                        "className": "Barbarian",
                        "classSource": "XPHB",
                        "level": 8
                    }
                }
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.classFeature: ["Ability Score Improvement|XPHB"]])) {
            try JSONDecoder().decode(Classes.self, from: data, configuration: Classes.emptyConfiguration(editions: [:]))
        }

        let parents = [4, 8].map { level in
            ClassFeature(
                name: "Ability Score Improvement",
                source: "XPHB",
                characterClass: "Barbarian|XPHB",
                level: level,
                entries: [.integer(level)],
            )
        }
        var configuration = Classes.emptyConfiguration(editions: [:])
        Classes(classFeatures: parents).addParents(to: &configuration)
        let classes = try JSONDecoder().decode(Classes.self, from: data, configuration: configuration)
        #expect(classes.classFeatures.map(\.level) == [4])
        #expect(classes.classFeatures.map(\.entries) == [[.integer(8)]])
    }
}
