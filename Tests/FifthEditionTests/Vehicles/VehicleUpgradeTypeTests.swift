//
//  VehicleUpgradeTypeTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Testing
@testable import FifthEdition

struct VehicleUpgradeTypeComparableTests {
    static let ordered: [VehicleUpgradeType] = [
        .warMachineArmor,
        .warMachineGadget,
        .warMachineWeapon,
        .shipFigurehead,
        .shipHull,
        .shipMiscellaneous,
        .shipMovement,
        .shipWeapon,
    ]

    @Test(arguments: ordered)
    func `Value does not compare less than itself`(value: VehicleUpgradeType) {
        #expect(!(value < value))
    }

    @Test(arguments: Array(ordered.enumerated()), Array(ordered.enumerated()))
    func `Value compares less than only those after it`(
        lhs: (offset: Int, element: VehicleUpgradeType),
        rhs: (offset: Int, element: VehicleUpgradeType),
    ) {
        #expect((lhs.element < rhs.element) == (lhs.offset < rhs.offset))
    }

    @Test(arguments: ordered)
    func `Comparison is transitive`(a: VehicleUpgradeType) {
        for b in Self.ordered where a < b {
            for c in Self.ordered where b < c {
                #expect(a < c, "\(a) < \(b) < \(c)")
            }
        }
    }

    @Test
    func `Sorting gives the same order regardless of initial order`() {
        #expect(Self.ordered.reversed().sorted() == Self.ordered)
    }
}
