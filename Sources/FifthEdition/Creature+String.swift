//
//  Creature+String.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/25.
//

extension Creature.HitPoints: CustomStringConvertible {
    public var description: String {
        switch self {
        case .hp(let notation, nil, _): "\(notation.average) (\(notation))"
        case let .hp(notation, givenAverage, _):
            "\(givenAverage!) (\(notation))"
        case let .unrollable(formula, average, _):
            "\(average) (\(formula))"
        case let .special(special, _): special
        }
    }
}
