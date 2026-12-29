//
//  ThreatRating+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct ThreatRatingFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Rating`() {
        let formatted = ThreatRating(.deadly, levels: 5...10).formatted(.threatRating(danger: "Trap"))
        #expect(formatted == "Deadly Trap (Levels 5–10)")
    }

    @Test
    func `Rating of nothing in particular`() {
        let formatted = ThreatRating(.deadly, levels: 5...10).formatted()
        #expect(formatted == "Deadly (Levels 5–10)")
    }

    @Test
    func `Rating for one level`() {
        let formatted = ThreatRating(.nuisance, levels: 3...3).formatted(.threatRating(danger: "Trap"))
        #expect(formatted == "Nuisance Trap (Level 3)")
    }

    @Test
    func `Rating for every level`() {
        let formatted = ThreatRating(.setback).formatted(.threatRating(danger: "Trap"))
        #expect(formatted == "Setback Trap")
    }

    @Test
    func `Rating with the threat last`() {
        let formatted = ThreatRating(.deadly, levels: 5...10)
            .formatted(.threatRating(case: .lowercased, danger: "Simple trap", threat: .trailing))
        #expect(formatted == "Simple trap (level 5–10, deadly threat)")
    }

    @Test
    func `Ratings`() {
        let formatted = [ThreatRating(.nuisance, levels: 5...10), ThreatRating(.deadly, levels: 1...4)]
            .formatted(.threatRatings(memberStyle: .threatRating(danger: "Trap")).locale(Self.locale))
        #expect(formatted == "Deadly Trap (Levels 1–4) or Nuisance Trap (Levels 5–10)")
    }
}
