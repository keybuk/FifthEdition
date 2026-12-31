//
//  BastionFacility+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct BastionFacilityCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "facility": [
                {
                    "name": "Orchard",
                    "source": "HB",
                    "level": 9,
                    "_copy": {
                        "name": "Garden",
                        "source": "XDMG",
                        "_mod": {
                            "entries": {"mode": "appendArr", "items": "It has trees."}
                        }
                    }
                },
                {
                    "name": "Garden",
                    "source": "XDMG",
                    "page": 341,
                    "facilityType": "special",
                    "level": 5,
                    "space": ["roomy"],
                    "hirelings": [{"exact": 1}],
                    "orders": ["harvest"],
                    "entries": ["Things grow here."]
                }
            ]
        }
        """#
        let facilities = try JSONDecoder().decode(
            BastionFacilities.self,
            from: Data(json.utf8),
            configuration: BastionFacilities.emptyConfiguration(editions: [:]),
        ).facilities
        #expect(facilities == [
            BastionFacility(
                name: "Orchard",
                source: "HB",
                copyOf: "Garden|XDMG",
                type: .special,
                level: 9,
                spaces: [.roomy],
                hirelings: [.init(.exact(1))],
                orders: [.harvest],
                entries: ["Things grow here.", "It has trees."],
            ),
            BastionFacility(
                name: "Garden",
                source: "XDMG",
                page: 341,
                type: .special,
                level: 5,
                spaces: [.roomy],
                hirelings: [.init(.exact(1))],
                orders: [.harvest],
                entries: ["Things grow here."],
            ),
        ])
    }

    @Test
    func `Copy changes the spaces, hirelings and orders`() throws {
        let json = #"""
        {
            "facility": [
                {
                    "name": "Orchard",
                    "source": "HB",
                    "_copy": {
                        "name": "Garden",
                        "source": "XDMG",
                        "_mod": {
                            "space": {"mode": "appendArr", "items": "vast"},
                            "hirelings": {"mode": "appendArr", "items": {"space": "vast", "exact": 2}},
                            "orders": {"mode": "appendArr", "items": "trade"}
                        }
                    }
                }
            ]
        }
        """#
        var configuration = BastionFacilities.emptyConfiguration(editions: [:])
        BastionFacilities(facilities: [
            BastionFacility(
                name: "Garden",
                source: "XDMG",
                type: .special,
                spaces: [.roomy],
                hirelings: [.init(.exact(1), space: .roomy)],
                orders: [.harvest],
            ),
        ]).addParents(to: &configuration)
        let facilities = try JSONDecoder()
            .decode(BastionFacilities.self, from: Data(json.utf8), configuration: configuration)
            .facilities
        #expect(facilities == [
            BastionFacility(
                name: "Orchard",
                source: "HB",
                copyOf: "Garden|XDMG",
                type: .special,
                spaces: [.roomy, .vast],
                hirelings: [.init(.exact(1), space: .roomy), .init(.exact(2), space: .vast)],
                orders: [.harvest, .trade],
            ),
        ])
    }

    @Test
    func `Copy of a facility in another file needs its parent`() throws {
        let json = #"""
        {
            "facility": [
                {"name": "Orchard", "source": "HB", "_copy": {"name": "Garden", "source": "XDMG"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.bastionFacility: ["Garden|XDMG"]])) {
            try JSONDecoder().decode(
                BastionFacilities.self,
                from: data,
                configuration: BastionFacilities.emptyConfiguration(editions: [:]),
            )
        }

        let parent = BastionFacility(name: "Garden", source: "XDMG", type: .special, level: 5)
        var configuration = BastionFacilities.emptyConfiguration(editions: [:])
        BastionFacilities(facilities: [parent]).addParents(to: &configuration)
        let facilities = try JSONDecoder().decode(BastionFacilities.self, from: data, configuration: configuration)
            .facilities
        #expect(facilities.map(\.level) == [parent.level])
        #expect(facilities.map(\.copyOf) == [parent.uid])
    }
}
