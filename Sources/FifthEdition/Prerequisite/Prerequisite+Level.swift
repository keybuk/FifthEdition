//
//  Prerequisite+Level.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension Prerequisite {
    /// Level that must be reached, which may be in a particular class.
    ///
    /// The level is the character's when no class is given, so an integer literal is enough:
    /// ```swift
    /// let prerequisite = Prerequisite(level: 4)
    /// ```
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Level: Equatable, Hashable, Sendable {
        /// Lowest level.
        @Init(label: "_")
        public var level: Int

        /// Class the level must be in, or `nil` for the level of the character.
        public var `class`: Class?

        /// Subclass the character must have, or `nil` for any subclass.
        public var subclass: Class?
    }
}

extension Prerequisite.Level: ExpressibleByIntegerLiteral {
    /// Initialize from an integer literal as a level in any class.
    public init(integerLiteral value: Int) {
        self.init(value)
    }
}

public extension Prerequisite.Level {
    /// Class or subclass.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Class: Equatable, Hashable, Sendable {
        /// Name of the class.
        @Init(label: "_")
        public var name: String

        /// Source identifier the class comes from.
        public var source: String?

        /// Places that the name of the class is printed.
        ///
        /// Usually empty, because the content already says which class it's for; every eldritch invocation needs levels
        /// in warlock.
        public var visibility: Set<Visibility> = []
    }
}

public extension Prerequisite.Level.Class {
    /// Place that the name of a class is printed.
    enum Visibility: String, CaseIterable, Sendable {
        /// In the prerequisite printed with the content.
        case content

        /// In lists of content.
        case list
    }
}
