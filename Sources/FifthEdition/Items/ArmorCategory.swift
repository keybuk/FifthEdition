//
//  ArmorCategory.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Category of armor.
public enum ArmorCategory: String, CaseIterable, Codable, Sendable {
    /// Light armor, such as leather, that hardly slows you down.
    case light

    /// Medium armor, such as a breastplate, that limits how well you can dodge.
    case medium

    /// Heavy armor, such as plate, that you don't dodge in.
    case heavy

    /// Shields, which are held rather than worn.
    case shield
}

extension ArmorCategory: Comparable {
    /// Categories are ordered from the lightest to the heaviest, as in the books' tables of armor, with shields last.
    public static func < (lhs: Self, rhs: Self) -> Bool {
        allCases.firstIndex(of: lhs)! < allCases.firstIndex(of: rhs)!
    }
}
