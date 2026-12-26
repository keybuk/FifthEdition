//
//  DomainTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Testing
@testable import FifthEdition

struct DomainCodableTests {
    @Test
    func `Known value`() throws {
        try testCodable(json: "\"Tempest\"", value: Domain.tempest)
    }

    @Test
    func `Unknown value`() throws {
        try testCodable(json: "\"SpideySense\"", value: Domain(rawValue: "SpideySense"))
    }
}

struct DomainComparableTests {
    @Test
    func `Values compare in order`() {
        #expect(Domain.arcana < Domain.life)
        #expect(Domain.life < Domain.war)
        #expect(Domain.arcana < Domain.war)
    }

    @Test
    func `Values don't compare less than those before them`() {
        #expect(!(Domain.life < Domain.arcana))
        #expect(!(Domain.war < Domain.life))
    }

    @Test
    func `Equal values don't compare less than each other`() {
        #expect(!(Domain.arcana < Domain.arcana))
    }
}
