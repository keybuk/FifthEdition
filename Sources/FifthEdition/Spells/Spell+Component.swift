//
//  Spell+Component.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/11/26.
//

import MemberwiseInit

public extension Spell {
    /// Component required to cast a spell.
    ///
    /// Components are ordered as a spell lists them: verbal, somatic, material, and then royalty.
    enum Component: Equatable, Hashable, Sendable {
        /// Verbal component.
        case verbal

        /// Somatic component.
        case somatic

        /// Material component.
        case material(Material)

        /// "Royalty" component, as introduced in Acquisitions Incorporated.
        case royalty
    }
}

extension Spell.Component: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        switch (lhs, rhs) {
        case (.verbal, .verbal): false
        case (.verbal, _): true
        case (_, .verbal): false
        case (.somatic, .somatic): false
        case (.somatic, _): true
        case (_, .somatic): false
        case let (.material(lhs), .material(rhs)): lhs < rhs
        case (.material, _): true
        case (_, .material): false
        case (.royalty, .royalty): false
        }
    }
}

public extension Spell.Component {
    /// Material component.
    ///
    /// For convenience, ``init(stringLiteral:)`` permits a material component to be specified as a string literal.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Material: Equatable, Hashable, Sendable {
        /// Description of the material component, which is empty when the spell gives none.
        @Init(label: "_")
        public var text: String

        /// Cost in copper pieces.
        public var cost: Int?

        /// Whether the material component is consumed by the spell.
        public var consumed: Consumed = .never
    }
}

extension Spell.Component.Material: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        if lhs.text != rhs.text {
            lhs.text < rhs.text
        } else if lhs.cost != rhs.cost {
            lhs.cost.map { cost in rhs.cost.map { cost < $0 } ?? false } ?? true
        } else {
            lhs.consumed < rhs.consumed
        }
    }
}

extension Spell.Component.Material: ExpressibleByStringLiteral {
    /// Initialize ``text`` from a string literal.
    public init(stringLiteral value: String) {
        self.init(value)
    }
}

public extension Spell.Component.Material {
    /// Whether a material component is consumed by the spell.
    enum Consumed: CaseIterable, Equatable, Hashable, Sendable {
        /// The material component is not consumed.
        case never

        /// The material component may be consumed, depending on how the spell is used.
        case optionally

        /// The material component is consumed.
        case always
    }
}

extension Spell.Component.Material.Consumed: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
