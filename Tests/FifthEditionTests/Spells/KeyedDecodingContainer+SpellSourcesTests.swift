//
//  KeyedDecodingContainer+SpellSourcesTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct KeyedDecodingContainerSpellSourcesTests {
    /// Object with an array of spells.
    private struct Container: Decodable {
        enum CodingKeys: String, CodingKey {
            case spells = "spell"
        }

        /// Classes and others that have the spells.
        let sources: SpellSources

        init(from decoder: any Decoder) throws {
            sources = try decoder.container(keyedBy: CodingKeys.self).decodeSpellSources(forKey: .spells)
        }
    }

    @Test
    func `Spells without classes are left out`() throws {
        let data = Data(#"""
        {
            "spell": [
                {"name": "Codball", "source": "HB", "classes": {"fromClassList": [{"name": "Wizard", "source": "PHB"}]}},
                {"name": "Cod Step", "source": "HB"}
            ]
        }
        """#.utf8)
        let sources = try JSONDecoder().decode(Container.self, from: data).sources
        #expect(sources == ["Codball|HB": .init(classes: [.init(name: "Wizard", source: "PHB")])])
    }

    @Test
    func `Spell that is there twice has the classes of both`() throws {
        let data = Data(#"""
        {
            "spell": [
                {"name": "Codball", "source": "HB", "classes": {"fromClassList": [{"name": "Wizard", "source": "PHB"}]}},
                {"name": "Codball", "source": "HB", "classes": {"fromClassList": [{"name": "Druid", "source": "PHB"}]}}
            ]
        }
        """#.utf8)
        let sources = try JSONDecoder().decode(Container.self, from: data).sources
        #expect(sources == [
            "Codball|HB": .init(classes: [.init(name: "Druid", source: "PHB"), .init(name: "Wizard", source: "PHB")]),
        ])
    }

    @Test
    func `No spells have no classes`() throws {
        #expect(try JSONDecoder().decode(Container.self, from: Data("{}".utf8)).sources == [:])
    }
}
