//
//  Skill+Proficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

extension Skill: ProficiencyValue {
    public typealias ProficiencyGroup = AnyProficiencyGroup

    /// Initialize from the name of the skill.
    /// - Parameter proficiencyName: Name of the skill.
    public init?(proficiencyName: String) {
        self.init(rawValue: proficiencyName)
    }

    /// Name of the skill.
    public var proficiencyName: String {
        rawValue
    }
}
