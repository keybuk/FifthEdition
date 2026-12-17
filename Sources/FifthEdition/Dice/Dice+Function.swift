//
//  Dice+Function.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/16/26.
//

public extension Dice {
    /// Function applied to the value of a notation.
    enum Function: String, CaseIterable, Equatable, Hashable, Sendable {
        /// Rounds up to a whole number.
        case ceiling = "ceil"

        /// Rounds down to a whole number.
        case floor

        /// Rounds to the nearest whole number.
        case round

        /// Returns the result of the function on a value.
        func callAsFunction(_ value: Double) -> Double {
            switch self {
            case .ceiling: value.rounded(.up)
            case .floor: value.rounded(.down)
            case .round: value.rounded()
            }
        }
    }
}
