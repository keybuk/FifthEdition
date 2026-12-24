//
//  StartingEquipment.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Equipment that a new character starts with.
///
/// For example, a book, and the choice of a holy symbol or 5 GP:
/// ```swift
/// let equipment: [StartingEquipment] = [
///     .all([.init(.item("book|phb"))]),
///     .choice(["a": [.init(.item("holy symbol|phb"))], "b": [.init(.coins(500))]]),
/// ]
/// ```
public enum StartingEquipment: Equatable, Hashable, Sendable {
    /// Everything in a list.
    case all([Equipment])

    /// One of several lists, by the letter that the books give each.
    case choice([String: [Equipment]])
}
