//
//  ItemMastery+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension ItemMastery: TagCoding {
    /// Maps each value to its tag, which is its name.
    public static let tags: [(ItemMastery, String)] = allCases.map { ($0, $0.rawValue) }
}
