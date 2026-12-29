//
//  VehicleUpgradeType+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleUpgradeTypeFormatStyleTests {
    static let locale = Locale(identifier: "en_US")

    @Test
    func `Type of upgrade`() {
        let formatted = VehicleUpgradeType.shipHull.formatted()
        #expect(formatted == "Ship Upgrade, Hull")
    }

    @Test
    func `Type of upgrade with the first word capitalized`() {
        let formatted = VehicleUpgradeType.shipHull.formatted(.vehicleUpgradeType(case: .sentence))
        #expect(formatted == "Ship upgrade, hull")
    }

    @Test
    func `Types of upgrade`() {
        let formatted = ([.shipWeapon, .shipHull] as Set<VehicleUpgradeType>)
            .formatted(.vehicleUpgradeTypes().locale(Self.locale))
        #expect(formatted == "Ship Upgrade, Hull or Ship Upgrade, Weapon")
    }
}
