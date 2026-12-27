//
//  Psionic+Mode.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/26/26.
//

import MemberwiseInit

public extension Psionic {
    /// Way to use a discipline.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Mode: Equatable, Hashable, Sendable {
        /// Name of the mode, which may contain inline markup.
        ///
        /// See <doc:Markup>.
        public var name: String

        /// Psi points that the mode costs, which is a range when the character chooses how many to spend.
        public var cost: ClosedRange<Int>?

        /// How long the character can concentrate on the mode, or `nil` if it doesn't need concentration.
        public var concentration: Concentration?

        /// Description of the mode.
        public var entries: [Entry] = []

        /// Effects to choose from when using the mode, each with a cost of its own.
        public var submodes: [Mode] = []
    }
}

public extension Psionic.Mode {
    /// How long a character can concentrate on a mode.
    @MemberwiseInit(.public)
    struct Concentration: Equatable, Hashable, Sendable {
        /// Number of units of time.
        @Init(label: "_")
        public var number: Int

        /// Unit of time.
        @Init(label: "_")
        public var unit: EffectDuration.Unit
    }
}
