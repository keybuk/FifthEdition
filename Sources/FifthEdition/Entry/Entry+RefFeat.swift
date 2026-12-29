//
//  Entry+RefFeat.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Reference to a feat.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct RefFeat: Equatable, Hashable, Sendable {
        /// UID of the feat.
        @Init(label: "_")
        public var feat: UID

        /// Name to display in place of the feat's name.
        public var name: String?
    }
}
