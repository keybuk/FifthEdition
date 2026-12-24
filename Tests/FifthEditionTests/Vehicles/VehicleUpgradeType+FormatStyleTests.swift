//
//  VehicleUpgradeType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleUpgradeTypeFormatStyleTests {
    @Test
    func `Type of upgrade`() {
        let formatted = VehicleUpgradeType.shipHull.formatted()
        #expect(formatted == "Ship Upgrade, Hull")
    }

    @Test
    func `Type of upgrade with the first word capitalized`() {
        let formatted = VehicleUpgradeType.shipHull.formatted(.vehicleUpgradeType(case: .firstCapitalized))
        #expect(formatted == "Ship upgrade, hull")
    }

    @Test
    func `Types of upgrade`() {
        let formatted = ([.shipWeapon, .shipHull] as Set<VehicleUpgradeType>).formatted(.vehicleUpgradeTypes())
        #expect(formatted == "Ship Upgrade, Hull or Ship Upgrade, Weapon")
    }
}
