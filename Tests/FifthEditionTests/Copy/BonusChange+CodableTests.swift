//
//  BonusChange+CodableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BonusChangeCodableTests {
    @Test
    func `Codes adding to every bonus`() throws {
        try testCodable(json: """
        {"mode": "scalarAddProp", "prop": "*", "scalar": -2}
        """, value: BonusChange<Skill>.add(-2))
    }

    @Test
    func `Codes adding to one bonus`() throws {
        try testCodable(json: """
        {"mode": "scalarAddProp", "prop": "con", "scalar": 2}
        """, value: BonusChange<Ability>.add(2, to: .constitution))
    }

    @Test
    func `Codes adding proficiency`() throws {
        try testCodable(json: """
        {"mode": "addSkills", "skills": {"perception": 1, "stealth": 2}}
        """, value: BonusChange<Skill>.addProficiency([.perception: .proficient, .stealth: .expertise]))
        try testCodable(json: """
        {"mode": "addSaves", "saves": {"con": 1}}
        """, value: BonusChange<Ability>.addProficiency([.constitution: .proficient]))
    }

    @Test
    func `Decodes adding proficiency in everything`() throws {
        #expect(try JSONDecoder().decode(BonusChange<Ability>.self, from: Data("""
        {"mode": "addAllSaves", "saves": 2}
        """.utf8)) == .addProficiency(Ability.allCases.reduce(into: [:]) { $0[$1] = .expertise }))
    }

    @Test
    func `Codes removing every bonus`() throws {
        try testCodable(json: #""remove""#, value: BonusChange<Skill>.removeAll)
    }

    @Test
    func `Unknown bonus throws`() {
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(BonusChange<Skill>.self, from: Data("""
            {"mode": "scalarAddProp", "prop": "SpideySense", "scalar": 2}
            """.utf8))
        }
    }
}
