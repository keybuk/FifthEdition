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
        var error = UnresolvedCopiesError(["Goblin|MM", "Dagger|PHB"], templates: ["Skeleton|MM"])
        error.formUnion(UnresolvedCopiesError(["Goblin|MM", "Fireball|PHB"], templates: ["Drow|MM"]))
        #expect(error == UnresolvedCopiesError(
            ["Goblin|MM", "Dagger|PHB", "Fireball|PHB"],
            templates: ["Skeleton|MM", "Drow|MM"],
        ))
    }
}
