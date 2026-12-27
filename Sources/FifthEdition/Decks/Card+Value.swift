//
//  Card+Value.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

import MemberwiseInit

public extension Card {
    /// Value of a card within its suit.
    ///
    /// Some values have a name, such as the ace, and those of the court.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Value: Equatable, Hashable, Sendable {
        /// Number that the value has.
        @Init(label: "_")
        public var number: Int

        /// Name of the value, as printed, or `nil` when it is known by its number.
        public var name: String?
    }
}

extension Card.Value: ExpressibleByIntegerLiteral {
    /// Initialize ``number`` from an integer literal, without a name.
    public init(integerLiteral value: Int) {
        self.init(value)
    }
}
