//
//  SpellSources+Classes+CodingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct SpellSourcesClassesCodingTests {
    /// Everything that can have a spell.
    static let classes = SpellSources.Classes(
        classes: [.init(name: "Wizard", source: "PHB")],
        classVariants: [.init(name: "Bard", source: "PHB", addedIn: "HB")],
        subclasses: [
            .init(
                name: "School of Codfishing",
                shortName: "Codfishing",
                characterClass: .init(name: "Wizard", source: "PHB"),
                source: "HB",
            ),
        ],
        species: [.init(name: "Codfolk", source: "HB")],
        backgrounds: ["Fisher|HB"],
        feats: ["Cod Initiate|HB"],
        optionalFeatures: [.init(name: "Pact of the Net", source: "HB")],
        groups: ["Fish|HB"],
    )

    /// The same, as the properties of a spell.
    static let json = #"""
    {
        "groups": [{"name": "Fish", "source": "HB"}],
        "classes": {
            "fromClassList": [{"name": "Wizard", "source": "PHB"}],
            "fromClassListVariant": [{"name": "Bard", "source": "PHB", "definedInSource": "HB"}],
            "fromSubclass": [
                {
                    "class": {"name": "Wizard", "source": "PHB"},
                    "subclass": {"name": "School of Codfishing", "shortName": "Codfishing", "source": "HB"}
                }
            ]
        },
        "races": [{"name": "Codfolk", "source": "HB"}],
        "backgrounds": [{"name": "Fisher", "source": "HB"}],
        "optionalfeatures": [{"name": "Pact of the Net", "source": "HB"}],
        "feats": [{"name": "Cod Initiate", "source": "HB"}]
    }
    """#

    @Test
    func `Classes code as the properties of a spell`() throws {
        let data = Data(Self.json.utf8)
        let classes = try JSONDecoder().decode(SpellSources.Classes.self, from: data, configuration: .spell)
        #expect(classes == Self.classes)

        let encoded = try JSONEncoder().encode(Self.classes, configuration: .spell)
        #expect(try JSONSerialization.jsonObject(with: encoded) as? NSDictionary
            == JSONSerialization.jsonObject(with: data) as? NSDictionary)
    }

    @Test
    func `Union has the classes of both`() {
        var classes = SpellSources.Classes(classes: [.init(name: "Druid", source: "PHB")])
        classes.formUnion(Self.classes)
        var expected = Self.classes
        expected.classes.insert(.init(name: "Druid", source: "PHB"))
        #expect(classes == expected)
    }
}
