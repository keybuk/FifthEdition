//
//  VehicleDimensions.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

/// How long and wide a vehicle is, from above.
///
/// The length of a ship is that of its keel, and its width is that of its beam.
@MemberwiseInit(.public, optionalsDefaultNil: true)
public struct VehicleDimensions: Equatable, Hashable, Sendable {
    /// Length in feet.
    public var length: Int

    /// Width in feet.
    public var width: Int
}
