//
//  VehicleUpgrade+CopyingTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleUpgradeCopyingTests {
    @Test
    func `Copy takes what it leaves out and changes its entries`() throws {
        let json = #"""
        {
            "vehicleUpgrade": [
                {
                    "name": "Smoother Sails",
                    "source": "HB",
                    "_copy": {
                        "name": "Smooth Sails",
                        "source": "HF",
                        "_mod": {"entries": {"mode": "replaceTxt", "replace": "Faster", "with": "Fastest"}}
                    }
                },
                {
                    "name": "Smooth Sails",
                    "entries": ["Faster."],
                    "source": "HF",
                    "page": 10,
                    "upgradeType": ["SHP:M"],
                    "cost": 1000
                }
            ]
        }
        """#
        let upgrades = try JSONDecoder().decode(
            Vehicles.self,
            from: Data(json.utf8),
            configuration: Vehicles.emptyConfiguration(editions: [:]),
        ).upgrades
        #expect(upgrades == [
            VehicleUpgrade(
                name: "Smoother Sails",
                source: "HB",
                copyOf: "Smooth Sails|HF",
                types: [.shipMovement],
                cost: .copper(1000),
                entries: ["Fastest."],
            ),
            VehicleUpgrade(
                name: "Smooth Sails",
                source: "HF",
                page: 10,
                types: [.shipMovement],
                cost: .copper(1000),
                entries: ["Faster."],
            ),
        ])
    }

    @Test
    func `Copy of an upgrade in another file needs its parent`() throws {
        let json = #"""
        {
            "vehicleUpgrade": [
                {"name": "Smoother Sails", "source": "HB", "_copy": {"name": "Smooth Sails", "source": "HF"}}
            ]
        }
        """#
        let data = Data(json.utf8)
        #expect(throws: UnresolvedCopiesError([.vehicleUpgrade: ["Smooth Sails|HF"]])) {
            try JSONDecoder().decode(
                Vehicles.self,
                from: data,
                configuration: Vehicles.emptyConfiguration(editions: [:]),
            )
        }

        let parent = VehicleUpgrade(name: "Smooth Sails", source: "HF", types: [.shipMovement], entries: ["Faster."])
        var configuration = Vehicles.emptyConfiguration(editions: [:])
        Vehicles(upgrades: [parent]).addParents(to: &configuration)
        let upgrades = try JSONDecoder().decode(Vehicles.self, from: data, configuration: configuration).upgrades
        #expect(upgrades.map(\.types) == [[.shipMovement]])
        #expect(upgrades.map(\.copyOf) == [parent.uid])
    }
}
