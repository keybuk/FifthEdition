//
//  AttributeScopes.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/7/26.
//

import Foundation

extension AttributeScopes {
    struct FifthEditionAttributes: AttributeScope {
        enum DiceAttribute: AttributedStringKey {
            typealias Value = Dice
            static let name = "Dice"
        }

        enum DiceNotationAttribute: AttributedStringKey {
            typealias Value = DiceNotation
            static let name = "DiceNotation"
        }

        enum DieAttribute: AttributedStringKey {
            typealias Value = Die
            static let name = "Die"
        }

        let dice: DiceAttribute
        let diceNotation: DiceNotationAttribute
        let die: DieAttribute
    }

    var fifthEditionAttributes: FifthEditionAttributes.Type {
        FifthEditionAttributes.self
    }
}

extension AttributeDynamicLookup {
    subscript<T: AttributedStringKey>(dynamicMember _: KeyPath<AttributeScopes.FifthEditionAttributes, T>) -> T {
        self[T.self]
    }
}
