//
//  ListChange+ChangeableTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

import Testing
@testable import FifthEdition

struct ListChangeChangeableTests {
    @Test
    func `applying(_:) changes the items a change adds`() throws {
        let change = ListChange<NamedItem>.append(["{@hit 1}"], ifMissing: true)
        #expect(try change.applying(.addToHit(1)) == .append(["{@hit 2}"], ifMissing: true))
    }

    @Test
    func `applying(_:) changes the change a list makes to its items`() throws {
        let change = ListChange<NamedItem>.each(.replace(Replacement("wolf", replacement: "{@hit 1}")))
        #expect(try change.applying(.addToHit(1)) == .each(.replace(Replacement("wolf", replacement: "{@hit 2}"))))
    }

    @Test
    func `applying(_:) changes the items that replace an item`() throws {
        let change = ListChange<NamedItem>.replace(.named("Bite"), with: ["{@hit 1}"])
        #expect(try change.applying(.addToHit(1)) == .replace(.named("Bite"), with: ["{@hit 2}"]))
    }

    @Test
    func `applying(_:) changes the items that replace every item`() throws {
        let change = ListChange<NamedItem>.replaceAll(with: ["{@hit 1}"])
        #expect(try change.applying(.addToHit(1)) == .replaceAll(with: ["{@hit 2}"]))
    }

    @Test
    func `applying(_:) leaves names as they are`() throws {
        let change = ListChange<NamedItem>.removeNamed(["{@hit 1}"])
        #expect(try change.applying(.addToHit(1)) == change)
    }
}
