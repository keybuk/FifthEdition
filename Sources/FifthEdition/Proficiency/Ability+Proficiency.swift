//
//  Ability+Proficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Ability: ProficiencyValue {
    public typealias ProficiencyGroup = AnyProficiencyGroup

    /// Initialize from the three-letter abbreviation used for proficiency in a saving throw.
    /// - Parameter proficiencyName: Abbreviation such as `str` or `dex`.
    public init?(proficiencyName: String) {
        self.init(abbreviation: proficiencyName)
    }

    /// Three-letter abbreviation used for proficiency in a saving throw.
    public var proficiencyName: String {
        abbreviation
    }
}
