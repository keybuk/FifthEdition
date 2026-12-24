//
//  Prerequisite+Proficiency.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Prerequisite {
    /// Proficiency that is required.
    enum Proficiency: Equatable, Hashable, Sendable {
        /// Proficiency, or training, with a category of armor.
        case armor(ArmorCategory)

        /// Proficiency in every one of the skills, or in any skill when empty.
        case skills(Set<Skill>)

        /// Proficiency with every one of the tools, or with any tool when empty.
        case tools(Set<Tool>)

        /// Proficiency with any one weapon of a category.
        case weapon(WeaponCategory)

        /// Proficiency with every weapon of a category.
        case weapons(WeaponCategory)
    }
}
