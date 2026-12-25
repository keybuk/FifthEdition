//
//  UnresolvedCopiesErrorTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct UnresolvedCopiesErrorTests {
    @Test
    func `Union adds the parents and templates of another error`() {
        var error = UnresolvedCopiesError([.creature: ["Goblin|MM"], .item: ["Dagger|PHB"]], templates: ["Skeleton|MM"])
        error.formUnion(UnresolvedCopiesError(
            [.creature: ["Orc|MM"], .spell: ["Fireball|PHB"]],
            templates: ["Drow|MM"],
        ))
        #expect(error == UnresolvedCopiesError(
            [.creature: ["Goblin|MM", "Orc|MM"], .item: ["Dagger|PHB"], .spell: ["Fireball|PHB"]],
            templates: ["Skeleton|MM", "Drow|MM"],
        ))
    }
}
