//
//  Vehicle+Cargo+FormatStyleTests.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation
import Testing
@testable import FifthEdition

struct VehicleCargoFormatStyleTests {
    @Test
    func `Cargo`() {
        let formatted = Vehicle.Cargo.tons(4000).formatted(.vehicleCargo.locale(Locale(identifier: "en_US")))
        #expect(formatted == "4,000 tons")
    }

    @Test
    func `Cargo of a ton`() {
        let formatted = Vehicle.Cargo.tons(1).formatted()
        #expect(formatted == "1 ton")
    }

    @Test
    func `Cargo of less than a ton`() {
        let formatted = Vehicle.Cargo.tons(0.5).formatted()
        #expect(formatted == "½ ton")
    }

    @Test
    func `Cargo that is described`() {
        let formatted = Vehicle.Cargo.special("normal gear").formatted()
        #expect(formatted == "normal gear")
    }
}
