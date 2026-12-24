//
//  VehiclePace.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// How far a vehicle travels in an hour.
///
/// A ship doesn't need to rest, so in a day it travels 24 times as far.
///
/// For convenience, ``init(integerLiteral:)`` and ``init(floatLiteral:)`` permit a pace to be specified as a number.
public struct VehiclePace: Equatable, Hashable, Sendable {
    /// Distance in miles.
    public var milesPerHour: Double

    /// Initialize a pace.
    /// - Parameter milesPerHour: Distance in miles that the vehicle travels in an hour.
    public init(_ milesPerHour: Double) {
        self.milesPerHour = milesPerHour
    }
}

extension VehiclePace: ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral {
    /// Initialize ``milesPerHour`` from a number literal.
    public init(floatLiteral value: Double) {
        self.init(value)
    }

    /// Initialize ``milesPerHour`` from an integer literal.
    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}

public extension VehiclePace {
    /// Distance in miles that the vehicle travels in a day.
    var milesPerDay: Double {
        milesPerHour * 24
    }
}
