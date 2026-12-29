//
//  CharacterClass+Feature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

import MemberwiseInit

public extension CharacterClass {
    /// Feature that a class gives, and what it means for the character's subclass.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Feature: Equatable, Hashable, Sendable {
        /// Identifier of the feature.
        @Init(label: "_")
        public var identifier: ClassFeature.Identifier

        /// How the feature gives those of the character's subclass at the same level, or `nil` when it doesn't.
        public var subclassGain: SubclassGain?

        /// Name of the feature in the class's table, such as `Channel Divinity (1/rest)`, or `nil` for its own name.
        public var tableDisplayName: String?
    }
}

extension CharacterClass.Feature: ExpressibleByStringLiteral {
    /// Initialize ``identifier`` from a string literal, for a feature that gives none of the subclass's.
    public init(stringLiteral value: String) {
        self.init(ClassFeature.Identifier(stringLiteral: value))
    }
}

public extension CharacterClass.Feature {
    /// How a feature of a class gives those of the character's subclass.
    enum SubclassGain: Equatable, Hashable, Sendable {
        /// The feature has rules of its own as well.
        case additional

        /// The feature only stands for those of the subclass.
        case placeholder
    }
}
