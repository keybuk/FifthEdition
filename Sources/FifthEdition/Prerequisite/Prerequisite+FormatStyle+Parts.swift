//
//  Prerequisite+FormatStyle+Parts.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import Foundation

extension Prerequisite.FormatStyle {
    /// Joins the parts of a prerequisite, all of which must be met.
    /// - Parameter parts: Text of each part.
    /// - Returns: Parts separated by commas, or by semicolons when any part has commas of its own.
    func join(_ parts: [AttributedString]) -> AttributedString {
        let comma = AttributedString(localized: ", ", bundle: .module, locale: locale)
        let separator = if parts.contains(where: { $0.characters.contains(comma.characters) }) {
            AttributedString(localized: "; ", bundle: .module, locale: locale)
        } else {
            comma
        }
        return parts.dropFirst().reduce(parts.first ?? AttributedString()) { $0 + separator + $1 }
    }

    /// Formats each part of a prerequisite that is printed.
    /// - Parameter value: Prerequisite to format.
    /// - Returns: Parts, in the order that they are printed.
    func parts(of value: Prerequisite) -> [AttributedString] {
        var parts: [AttributedString?] = []

        parts.append(value.level.flatMap(format(level:)))
        if let pact = value.pact {
            parts.append(AttributedString(localized: "Pact of the \(pact.rawValue)", bundle: .module, locale: locale))
        }
        if let patron = value.patron {
            parts.append(AttributedString(localized: "\(patron.rawValue) patron", bundle: .module, locale: locale))
        }
        parts.append(choice(value.spells.map(format(spell:))))

        // Species, whose kind comes once after all of them.
        if let species = choice(value.species.map(format(species:))) {
            let attributed = switch kind {
            case .shown: AttributedString(localized: "\(species) Species", bundle: .module, locale: locale)
            case .hidden: species
            }
            parts.append(attributed)
        }

        if let alignments = value.alignments {
            let attributed = switch `case` {
            case .titleCased: alignments.formatted(.alignments(case: .capitalized).attributed.locale(locale))
            case .lowercased: alignments.formatted(.alignments(case: .lowercased).attributed.locale(locale))
            }
            parts.append(attributed)
        }
        parts.append(format(abilities: value.abilities))
        parts.append(format(proficiencies: value.proficiencies))
        if value.expertise == .skill {
            parts.append(AttributedString(localized: "Expertise in a skill", bundle: .module, locale: locale))
        }

        // Ability to cast spells.
        parts.append(value.spellcasting.map(format(spellcasting:)))
        parts.append(format(spellcastingFocuses: value.spellcastingFocuses))
        if value.isPsionic {
            parts.append(AttributedString(
                localized: "Psionic Talent feature or Wild Talent feat",
                bundle: .module,
                locale: locale,
            ))
        }

        // Features, whose kind comes once after all of them.
        if let features = choice(value.features.map { $0.formatted(.markup.attributed.locale(locale)) }) {
            let attributed = switch (kind, value.features.count) {
            case (.shown, 1): AttributedString(localized: "\(features) Feature", bundle: .module, locale: locale)
            case (.shown, _): AttributedString(localized: "\(features) Features", bundle: .module, locale: locale)
            case (.hidden, _): features
            }
            parts.append(attributed)
        }

        // Feats, optional features, and backgrounds.
        parts.append(choice(value.feats.map { format(content: $0, entity: .feat) }))
        parts.append(choice(value.featCategories.map { featCount in
            if featCount.count == 1 {
                let category = featCount.category.formatted(.featCategory().attributed.locale(locale))
                return AttributedString(localized: "Any \(category)", bundle: .module, locale: locale)
            } else {
                let count = featCount.count.formatted(.number.locale(locale))
                let category = featCount.category.formatted(.featCategory(form: .plural).attributed.locale(locale))
                return AttributedString(localized: "Any \(count) \(category)", bundle: .module, locale: locale)
            }
        }))
        parts.append(choice(value.optionalFeatures.map { format(content: $0, entity: .optionalFeature) }))
        parts.append(choice(value.backgrounds.map { format(name: $0.name, text: $0.text) }))

        // Items, and their types and properties.
        parts.append(choice(value.items.map { $0.formatted(.markup.attributed.locale(locale)) }))
        if !value.itemTypes.isEmpty {
            let names = value.itemTypes.map { AttributedString($0.value.rawValue) }
            parts.append(names.formatted(.list(type: .and).locale(locale)))
        }
        if let itemProperties = value.itemProperties {
            if itemProperties.isEmpty {
                parts.append(AttributedString(localized: "No Other Properties", bundle: .module, locale: locale))
            } else {
                let names = itemProperties.map(format(itemProperty:)).formatted(.list(type: .and).locale(locale))
                parts.append(AttributedString(localized: "\(names) Property", bundle: .module, locale: locale))
            }
        }

        // Things about the campaign and the character's place in it.
        if !value.campaigns.isEmpty {
            let campaigns = value.campaigns.map(\.rawValue).sorted().formatted(.list(type: .or).locale(locale))
            parts.append(AttributedString(localized: "\(campaigns) Campaign", bundle: .module, locale: locale))
        }
        if !value.cultures.isEmpty {
            let cultures = value.cultures.sorted().formatted(.list(type: .or).locale(locale))
            parts.append(AttributedString(localized: "\(cultures) Culture", bundle: .module, locale: locale))
        }
        if !value.classGroups.isEmpty {
            // Capitalization of English game term not localized.
            let classGroups = value.classGroups
                .map(\.rawValue.capitalized)
                .sorted()
                .formatted(.list(type: .or).locale(locale))
            parts.append(AttributedString(localized: "\(classGroups) Group", bundle: .module, locale: locale))
        }
        if !value.memberships.isEmpty {
            let memberships = value.memberships.map(\.rawValue).sorted().formatted(.list(type: .or).locale(locale))
            parts.append(AttributedString(
                localized: "Membership in the \(memberships)",
                bundle: .module,
                locale: locale,
            ))
        }

        parts.append(value.other.map { $0.text.formatted(.markup.attributed.locale(locale)) })
        if let categories = choice(value.exclusiveFeatCategories
            .sorted()
            .map { $0.formatted(.featCategory().attributed.locale(locale)) })
        {
            parts.append(AttributedString(
                localized: "Can’t Have Another \(categories)",
                bundle: .module,
                locale: locale,
            ))
        }

        return parts.compactMap(\.self)
    }
}

private extension Prerequisite.FormatStyle {
    /// Formats values, any one of which is enough.
    /// - Parameter values: Text of each value.
    /// - Returns: List of the values, or `nil` when there are none.
    func choice(_ values: [AttributedString]) -> AttributedString? {
        if values.isEmpty { nil } else { values.formatted(.list(type: .or).locale(locale)) }
    }

    /// Formats a choice of ability scores.
    /// - Parameter abilities: Lowest scores, with every one of those in an element needed.
    /// - Returns: Abilities and scores, with the score only once when it is the same for all, or `nil` when there are
    ///   none.
    func format(abilities: [[Ability: Int]]) -> AttributedString? {
        let scores = Set(abilities.flatMap(\.values))
        let isSameScore = scores.count == 1
        let choices = abilities.map { abilities in
            abilities
                .sorted { $0.key < $1.key }
                .map { ability, score in
                    let ability = ability.formatted(.ability().attributed.locale(locale))
                    return if isSameScore { ability } else { format(minimum: score, of: ability) }
                }
                .formatted(.list(type: .and).locale(locale))
        }
        guard let choices = choice(choices) else { return nil }
        return if isSameScore, let score = scores.first { format(minimum: score, of: choices) } else { choices }
    }

    /// Formats a property of an item.
    /// - Parameter itemProperty: Property to format.
    /// - Returns: Name of the property, which refers to its rules.
    func format(itemProperty: Sourced<ItemProperty>) -> AttributedString {
        var attributed = AttributedString(itemProperty.value.rawValue)
        attributed.reference = .content(.itemProperty, name: itemProperty.uid.name, source: itemProperty.source)
        attributed.itemProperty = itemProperty.value
        return attributed
    }

    /// Formats a feat or optional feature.
    /// - Parameters:
    ///   - content: Identifier and name to format.
    ///   - entity: Kind of content that is identified.
    /// - Returns: Name of the content, which refers to it.
    func format(content: Prerequisite.Content, entity: Entity) -> AttributedString {
        var attributed = AttributedString(content.displayName ?? content.uid.name)
        attributed.reference = .content(entity, name: content.uid.name, source: content.uid.source)
        return switch `case` {
        case .titleCased: attributed.titleCased
        case .lowercased: attributed
        }
    }

    /// Formats a level.
    /// - Parameter level: Level and class to format.
    /// - Returns: Level and any visible class, or `nil` for the first level of a class that isn't visible, which goes
    ///   without saying.
    func format(level: Prerequisite.Level) -> AttributedString? {
        let formatter = NumberFormatter()
        formatter.numberStyle = .ordinal
        formatter.locale = locale

        let number = level.level.formatted(.number.locale(locale))
        let ordinal = formatter.string(from: level.level as NSNumber) ?? number
        let attributed = switch self.level {
        case .cardinal: AttributedString(localized: "Level \(number)+", bundle: .module, locale: locale)
        case .ordinal: AttributedString(localized: "\(ordinal) level", bundle: .module, locale: locale)
        }

        // The class is printed when it, or the subclass, is visible.
        let className: String? = if let levelClass = level.class {
            if let subclass = level.subclass, subclass.visibility.contains(.content) {
                String(localized: "\(levelClass.name) (\(subclass.name))", bundle: .module, locale: locale)
            } else if levelClass.visibility.contains(.content) {
                levelClass.name
            } else {
                nil
            }
        } else {
            nil
        }

        // Everyone in a class has its first level.
        let isLevelVisible = level.level > 1 || (level.class == nil && level.subclass == nil)
        return switch (isLevelVisible, className) {
        case (false, nil): nil
        case let (false, className?): AttributedString(className)
        case (true, nil): attributed
        case let (true, className?):
            AttributedString(localized: "\(attributed) \(className)", bundle: .module, locale: locale)
        }
    }

    /// Formats the lowest score that is enough.
    /// - Parameters:
    ///   - minimum: Lowest score.
    ///   - abilities: Text of the abilities that need the score.
    /// - Returns: Abilities and score.
    func format(minimum: Int, of abilities: AttributedString) -> AttributedString {
        let score = minimum.formatted(.number.locale(locale))
        return switch self.minimum {
        case .abbreviated: AttributedString(localized: "\(abilities) \(score)+", bundle: .module, locale: locale)
        case .spelledOut:
            AttributedString(localized: "\(abilities) \(score) or higher", bundle: .module, locale: locale)
        }
    }

    /// Formats the name of a species or background.
    /// - Parameters:
    ///   - name: Name, as it is in the data.
    ///   - text: Text to print in place of the name.
    /// - Returns: Text, or the name when there is none.
    func format(name: String, text: String?) -> AttributedString {
        if let text {
            text.formatted(.markup.attributed.locale(locale))
        } else {
            switch `case` {
            case .titleCased: AttributedString(name).titleCased
            case .lowercased: AttributedString(name)
            }
        }
    }

    /// Formats a choice of proficiencies.
    /// - Parameter proficiencies: Proficiencies to format.
    /// - Returns: List of the proficiencies, or `nil` when there are none.
    func format(proficiencies: [Prerequisite.Proficiency]) -> AttributedString? {
        // A choice of single skills, or of single tools, is one proficiency with a choice in it.
        let skills: [Skill] = proficiencies.compactMap { proficiency in
            if case let .skills(skills) = proficiency, skills.count == 1 { skills.first } else { nil }
        }
        if skills.count > 1, skills.count == proficiencies.count {
            let skills = skills.formatted(.list(memberStyle: .skill().attributed, type: .or).locale(locale))
            return AttributedString(localized: "Proficiency in the \(skills) skill", bundle: .module, locale: locale)
        }
        let tools: [Tool] = proficiencies.compactMap { proficiency in
            if case let .tools(tools) = proficiency, tools.count == 1 { tools.first } else { nil }
        }
        if tools.count > 1, tools.count == proficiencies.count {
            let tools = tools.formatted(.list(memberStyle: .tool().attributed, type: .or).locale(locale))
            return AttributedString(localized: "Proficiency with \(tools)", bundle: .module, locale: locale)
        }

        return choice(proficiencies.map(format(proficiency:)))
    }

    /// Formats a proficiency.
    /// - Parameter proficiency: Proficiency to format.
    /// - Returns: Proficiency, or training for armor in 2024 books.
    func format(proficiency: Prerequisite.Proficiency) -> AttributedString {
        // Capitalization of English game term not localized.
        switch (proficiency, training) {
        case (.armor(.shield), .training):
            AttributedString(localized: "Shield Training", bundle: .module, locale: locale)
        case (.armor(.shield), .proficiency):
            AttributedString(localized: "Proficiency with shields", bundle: .module, locale: locale)
        case let (.armor(category), .training):
            // Capitalization of English game term not localized.
            AttributedString(
                localized: "\(category.rawValue.capitalized) Armor Training",
                bundle: .module,
                locale: locale,
            )
        case let (.armor(category), .proficiency):
            AttributedString(
                localized: "Proficiency with \(category.rawValue) armor",
                bundle: .module,
                locale: locale,
            )
        case (.skills([]), _):
            AttributedString(localized: "Proficiency in a skill", bundle: .module, locale: locale)
        case let (.skills(skills), _):
            format(skills: skills)
        case (.tools([]), _):
            AttributedString(localized: "Proficiency with a tool", bundle: .module, locale: locale)
        case let (.tools(tools), _):
            format(tools: tools)
        case let (.weapon(category), _):
            AttributedString(
                localized: "Proficiency with a \(category.rawValue) weapon",
                bundle: .module,
                locale: locale,
            )
        case let (.weapons(category), _):
            // Capitalization of English game term not localized.
            AttributedString(
                localized: "\(category.rawValue.capitalized) Weapon Proficiency",
                bundle: .module,
                locale: locale,
            )
        }
    }

    /// Formats proficiency in every one of the skills.
    /// - Parameter skills: Skills to format.
    /// - Returns: Proficiency in the skills.
    func format(skills: Set<Skill>) -> AttributedString {
        let names = skills
            .sorted { $0.rawValue < $1.rawValue }
            .formatted(.list(memberStyle: .skill().attributed, type: .and).locale(locale))
        return if skills.count == 1 {
            AttributedString(localized: "Proficiency in the \(names) skill", bundle: .module, locale: locale)
        } else {
            AttributedString(localized: "Proficiency in the \(names) skills", bundle: .module, locale: locale)
        }
    }

    /// Formats a species.
    /// - Parameter species: Species to format.
    /// - Returns: Name of the species, and of any subspecies.
    func format(species: Prerequisite.Species) -> AttributedString {
        let name = format(name: species.name, text: species.text)
        return if let subspecies = species.subspecies {
            // Capitalization of English game term not localized.
            switch `case` {
            case .titleCased:
                AttributedString(
                    localized: "\(name) (\(AttributedString(subspecies).titleCased))",
                    bundle: .module,
                    locale: locale,
                )
            case .lowercased:
                AttributedString(localized: "\(name) (\(subspecies))", bundle: .module, locale: locale)
            }
        } else {
            name
        }
    }

    /// Formats a spell.
    /// - Parameter spell: Spell to format.
    /// - Returns: Name of the spell, which refers to it, or a description of the spells that are enough.
    func format(spell: Prerequisite.Spell) -> AttributedString {
        switch spell {
        case let .cantrip(uid):
            AttributedString(
                localized: "\(format(content: .init(uid), entity: .spell)) cantrip",
                bundle: .module,
                locale: locale,
            )
        case let .curse(uid):
            AttributedString(
                localized: "\(format(content: .init(uid), entity: .spell)) spell or a warlock feature that curses",
                bundle: .module,
                locale: locale,
            )
        case let .matching(filter: _, text: text, summary: _):
            text.formatted(.markup.attributed.locale(locale))
        case let .spell(uid):
            format(content: .init(uid), entity: .spell)
        }
    }

    /// Formats an ability to cast spells.
    /// - Parameter spellcasting: Ability to format.
    /// - Returns: Description of the ability.
    func format(spellcasting: Prerequisite.Spellcasting) -> AttributedString {
        switch (spellcasting, `case`) {
        case (.any, _):
            AttributedString(
                localized: "The ability to cast at least one spell",
                bundle: .module,
                locale: locale,
            )
        case (.feature, .titleCased):
            AttributedString(localized: "Spellcasting Feature", bundle: .module, locale: locale)
        case (.feature, .lowercased):
            AttributedString(localized: "Spellcasting feature", bundle: .module, locale: locale)
        case (.featureOrPactMagic, .titleCased):
            AttributedString(localized: "Spellcasting or Pact Magic Feature", bundle: .module, locale: locale)
        case (.featureOrPactMagic, .lowercased):
            AttributedString(localized: "Spellcasting or Pact Magic feature", bundle: .module, locale: locale)
        case (.preparation, _):
            AttributedString(
                localized: "Spellcasting feature from a class that prepares spells",
                bundle: .module,
                locale: locale,
            )
        }
    }

    /// Formats a choice of spellcasting focuses.
    /// - Parameter spellcastingFocuses: Focuses to format.
    /// - Returns: List of the focuses, or `nil` when there are none.
    func format(spellcastingFocuses: Set<Prerequisite.SpellcastingFocus>) -> AttributedString? {
        if spellcastingFocuses.isEmpty { return nil }
        if spellcastingFocuses.contains(.any) {
            return switch `case` {
            case .titleCased:
                AttributedString(localized: "Ability to use a Spellcasting Focus", bundle: .module, locale: locale)
            case .lowercased:
                AttributedString(localized: "Ability to use a spellcasting focus", bundle: .module, locale: locale)
            }
        }

        let focuses = spellcastingFocuses
            .sorted()
            .map { focus in
                switch focus {
                // Any focus is handled above.
                case .any, .arcane: String(localized: "an Arcane Focus", bundle: .module, locale: locale)
                case .artisansTools: String(localized: "Artisan’s Tools", bundle: .module, locale: locale)
                case .druidic: String(localized: "a Druidic Focus", bundle: .module, locale: locale)
                case .holySymbol: String(localized: "a Holy Symbol", bundle: .module, locale: locale)
                case .tool: String(localized: "a tool", bundle: .module, locale: locale)
                }
            }
            .formatted(.list(type: .or).locale(locale))
        return switch `case` {
        case .titleCased:
            AttributedString(
                localized: "Ability to use \(focuses) as a Spellcasting Focus",
                bundle: .module,
                locale: locale,
            )
        case .lowercased:
            AttributedString(
                localized: "Ability to use \(focuses) as a spellcasting focus",
                bundle: .module,
                locale: locale,
            )
        }
    }

    /// Formats proficiency with every one of the tools.
    /// - Parameter tools: Tools to format.
    /// - Returns: Proficiency with the tools.
    func format(tools: Set<Tool>) -> AttributedString {
        let names = tools
            .sorted { $0.rawValue < $1.rawValue }
            .formatted(.list(memberStyle: .tool().attributed, type: .and).locale(locale))
        return AttributedString(localized: "Proficiency with \(names)", bundle: .module, locale: locale)
    }
}
