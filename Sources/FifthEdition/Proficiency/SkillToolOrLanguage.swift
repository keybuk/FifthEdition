//
//  SkillToolOrLanguage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// Skill, tool, or language, for a choice that isn't limited to one of them.
///
/// Expertise is given in skills and tools, and some feats and species let a player choose from all three.
public enum SkillToolOrLanguage: Equatable, Hashable, Sendable {
    /// Language.
    case language(Language)

    /// Skill.
    case skill(Skill)

    /// Tool.
    case tool(Tool)
}

extension SkillToolOrLanguage: ProficiencyValue {
    /// Group of skills, tools, or languages that a player may choose any of.
    public enum ProficiencyGroup: String, CaseIterable, Sendable {
        /// Any artisan's tools.
        case artisansTools = "anyArtisansTool"

        /// Any exotic language.
        case exoticLanguage = "anyExoticLanguage"

        /// Any gaming set.
        case gamingSet = "anyGamingSet"

        /// Any language.
        case language = "anyLanguage"

        /// Any musical instrument.
        case musicalInstrument = "anyMusicalInstrument"

        /// Any skill that the character already has proficiency in.
        case proficientSkill = "anyProficientSkill"

        /// Any tool that the character already has proficiency with.
        case proficientTool = "anyProficientTool"

        /// Any rare language.
        case rareLanguage = "anyRareLanguage"

        /// Any skill.
        case skill = "anySkill"

        /// Any standard language.
        case standardLanguage = "anyStandardLanguage"

        /// Any tool.
        case tool = "anyTool"
    }

    /// Initialize from the name of a known skill, tool, or language, or the name and source of any tool.
    /// - Parameter proficiencyName: Name of the skill, tool, or language.
    public init?(proficiencyName: String) {
        // Only the known names of tools and languages say which of them an unknown name would be.
        if let skill = Skill(rawValue: proficiencyName) {
            self = .skill(skill)
        } else if let tool = Tool(option: proficiencyName) {
            self = .tool(tool)
        } else if let language = Language(option: proficiencyName) {
            self = .language(language)
        } else if proficiencyName.contains("|") {
            // Tools are items, so only they are named with a source ("engineering kit|MH").
            self = .tool(Tool(rawValue: proficiencyName))
        } else {
            return nil
        }
    }

    /// Name of the skill, tool, or language.
    public var proficiencyName: String {
        switch self {
        case let .language(language): language.rawValue
        case let .skill(skill): skill.rawValue
        case let .tool(tool): tool.rawValue
        }
    }
}
