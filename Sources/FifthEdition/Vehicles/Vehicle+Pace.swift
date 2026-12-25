//
//  Vehicle+Pace.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Vehicle {
    /// How far a vehicle travels in an hour.
    ///
    /// A ship doesn't need to rest, so in a day it travels 24 times as far.
    ///
    /// For convenience, ``init(integerLiteral:)`` and ``init(floatLiteral:)`` permit a pace to be specified as a
    /// number.
    struct Pace: Equatable, Hashable, Sendable {
        /// Distance in miles.
        public var milesPerHour: Double

        /// Initialize a pace.
        /// - Parameter milesPerHour: Distance in miles that the vehicle travels in an hour.
        public init(_ milesPerHour: Double) {
            self.milesPerHour = milesPerHour
        }
    }
}

extension Vehicle.Pace: ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral {
    /// Initialize ``milesPerHour`` from a number literal.
    public init(floatLiteral value: Double) {
        self.init(value)
    }

    /// Initialize ``milesPerHour`` from an integer literal.
    public init(integerLiteral value: Int) {
        self.init(Double(value))
    }
}

public extension Vehicle.Pace {
    /// Distance in miles that the vehicle travels in a day.
    var milesPerDay: Double {
        milesPerHour * 24
    }
}
