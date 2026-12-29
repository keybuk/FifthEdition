//
//  ClassFeature+Form.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension ClassFeature {
    /// Form that a feature is printed in, in place of a heading followed by its entries.
    enum Form: String, CaseIterable, Codable, Sendable {
        /// In a box of its own, set apart from the other features.
        case inset

        /// As an item of a list, with its name at the start of the text.
        case item
    }
}
