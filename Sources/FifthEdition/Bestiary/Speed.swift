//
//  Speed.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/19/26.
//

/// Speed.
///
/// On its turn, a creature can move a distance equal to or less than its Speed, given in the associated value of
/// ``speed(_:condition:)``. Human-readable text detailing any conditions for the speed is given in the `condition`
/// associated value.
///
/// For convenience, ``init(integerLiteral:)`` permits ``Speed`` values to be specified as integer literals.
///
/// The `condition` associated value may contain inline markup, see <doc:Markup>.
public enum Speed: Equatable, Hashable, Sendable {
    /// Speed in feet; `condition` is the circumstance in which it applies.
    case speed(Int, condition: String? = nil)

    /// Speed is equal to the creature's walking speed.
    case walkingSpeed
}

extension Speed: ExpressibleByIntegerLiteral {
    /// Initialize ``speed(_:condition:)`` from an integer literal.
    public init(integerLiteral value: Int) {
        self = .speed(value)
    }
}

extension Speed: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case let (.speed(lhsSpeed, lhsCondition), .speed(rhsSpeed, rhsCondition)):
            if lhsSpeed != rhsSpeed {
                lhsSpeed < rhsSpeed
            } else {
                switch (lhsCondition, rhsCondition) {
                case let (lhsCondition?, rhsCondition?): lhsCondition < rhsCondition
                case (nil, _?): true
                default: false
                }
            }
        case (.walkingSpeed, .walkingSpeed): false
        case (_, .walkingSpeed): true
        default: false
        }
    }
}
