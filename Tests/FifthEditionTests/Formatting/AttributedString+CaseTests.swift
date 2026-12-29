//
//  AttributedString+CaseTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct AttributedStringCaseTests {
    @Test
    func `capitalized capitalizes each word`() {
        let attributed = AttributedString("typically lawful good")
        #expect(attributed.capitalized == AttributedString("Typically Lawful Good"))
    }

    @Test
    func `capitalized keeps attributes of runs`() throws {
        var attributed = AttributedString("typically lawful good")
        let range = try #require(attributed.range(of: "lawful good"))
        attributed[range].alignment = .lawfulGood

        let capitalized = attributed.capitalized
        #expect(String(capitalized.characters) == "Typically Lawful Good")

        let alignments = capitalized.runs.map(\.alignment)
        #expect(alignments == [nil, .lawfulGood])

        let capitalizedRange = try #require(capitalized.range(of: "Lawful Good"))
        #expect(capitalized[capitalizedRange].alignment == .lawfulGood)
    }

    @Test
    func `capitalized does not capitalize run within word`() throws {
        var attributed = AttributedString("TYPICALLY")
        let range = try #require(attributed.range(of: "CALL"))
        attributed[range].inlinePresentationIntent = .stronglyEmphasized

        let capitalized = attributed.capitalized
        #expect(String(capitalized.characters) == "Typically")

        let capitalizedRange = try #require(capitalized.range(of: "call"))
        #expect(capitalized[capitalizedRange].inlinePresentationIntent == .stronglyEmphasized)
    }

    @Test
    func `capitalized of empty string is empty`() {
        #expect(AttributedString().capitalized == AttributedString())
    }

    @Test
    func `lowercased() lowercases each letter`() {
        let attributed = AttributedString("Typically Lawful Good")
        #expect(attributed.lowercased() == AttributedString("typically lawful good"))
    }

    @Test
    func `lowercased() keeps attributes of runs`() throws {
        var attributed = AttributedString("Typically Lawful Good")
        let range = try #require(attributed.range(of: "Lawful Good"))
        attributed[range].alignment = .lawfulGood

        let lowercased = attributed.lowercased()
        #expect(String(lowercased.characters) == "typically lawful good")

        let lowercasedRange = try #require(lowercased.range(of: "lawful good"))
        #expect(lowercased[lowercasedRange].alignment == .lawfulGood)
    }

    @Test
    func `sentenceCased capitalizes only the first letter`() {
        #expect(AttributedString("shields (Druids only)").sentenceCased == AttributedString("Shields (Druids only)"))
        #expect(AttributedString().sentenceCased == AttributedString())
    }

    @Test
    func `titleCased leaves short words in lowercase`() {
        let attributed = AttributedString("initiate of high sorcery")
        #expect(attributed.titleCased == AttributedString("Initiate of High Sorcery"))
    }

    @Test
    func `titleCased capitalizes a short word at the start`() {
        let attributed = AttributedString("the raven queen")
        #expect(attributed.titleCased == AttributedString("The Raven Queen"))
    }

    @Test
    func `titleCased keeps attributes of runs`() throws {
        var attributed = AttributedString("circle of the moon")
        let range = try #require(attributed.range(of: "moon"))
        attributed[range].inlinePresentationIntent = .stronglyEmphasized

        let titleCased = attributed.titleCased
        #expect(String(titleCased.characters) == "Circle of the Moon")

        let titleCasedRange = try #require(titleCased.range(of: "Moon"))
        #expect(titleCased[titleCasedRange].inlinePresentationIntent == .stronglyEmphasized)
    }
}
