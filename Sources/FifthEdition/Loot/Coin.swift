//
//  Coin.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/27/26.
//

/// Coin that treasure is made of.
///
/// The order is that of their value, from the least to the most.
public enum Coin: String, CaseIterable, Codable, CodingKeyRepresentable, Sendable {
    /// Copper piece.
    case copper = "cp"

    /// Silver piece, worth 10 copper pieces.
    case silver = "sp"

    /// Electrum piece, worth 5 silver pieces.
    case electrum = "ep"

    /// Gold piece, worth 10 silver pieces.
    case gold = "gp"

    /// Platinum piece, worth 10 gold pieces.
    case platinum = "pp"
}

extension Coin: Comparable {
    /// Compares by the order of the cases.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
