//
//  Domain+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct DomainFormatStyleTests {
    @Test(arguments: [(.tempest, "Tempest"), (Domain(rawValue: "SpideySense"), "SpideySense")])
    func `domain formats domain`(domain: Domain, expected: String) {
        let formatted = domain.formatted(.domain)
        #expect(formatted == expected)

        let attributed = domain.formatted(.domain.attributed)
        #expect(String(attributed.characters) == formatted)
        #expect(attributed.domain == domain)
    }
}

struct DomainListFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    static let expectedValues: [(Set<Domain>, String)] = [
        ([], ""),
        ([.war], "War"),
        ([.war, .life], "Life, War"),
        ([.war, .life, .knowledge], "Knowledge, Life, War"),
    ]

    @Test(arguments: expectedValues)
    func `domains() formats domains`(domains: Set<Domain>, expected: String) {
        #expect(domains.formatted(.domains().locale(Self.locale)) == expected)
        #expect(String(domains.formatted(.domains().attributed.locale(Self.locale)).characters) == expected)
    }
}
