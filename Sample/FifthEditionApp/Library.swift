//
//  Library.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import Foundation
import Observation

/// Content read from a 5etools source directory.
@MainActor
@Observable
final class Library {
    /// Rules for actions, grouped by source.
    private(set) var actions: [SourceGroup<Action.Rules>] = []

    /// Rules for conditions, diseases and statuses.
    private(set) var conditionsAndDiseases = ConditionsAndDiseases(condition: [], disease: [], status: [])

    /// Creatures, grouped by source.
    private(set) var creatures: [SourceGroup<Creature>] = []

    /// Whether a directory is being read.
    private(set) var isLoading = false

    /// Rules for languages, grouped by source.
    private(set) var languages: [SourceGroup<Language.Rules>] = []

    /// Rules, grouped by source.
    private(set) var rules: [SourceGroup<Rule>] = []

    /// Rules for senses.
    private(set) var senses: Senses = []

    /// Rules for skills.
    private(set) var skills: Skills = []

    /// Spells, grouped by source.
    private(set) var spells: [SourceGroup<Spell>] = []

    /// Returns the content that a reference in markup refers to.
    ///
    /// Each kind of content has a source that a reference to it means when it doesn't give one.
    /// - Parameter reference: Reference from markup.
    /// - Returns: `nil` if the content hasn't been read, or is of a kind that the app doesn't display.
    func content(for reference: MarkupReference) -> ReferencedContent? {
        guard case let .content(entity, name, source) = reference else { return nil }

        switch entity {
        // {@action dash|XPHB}
        case .action:
            guard let rules = actions.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .action(rules)

        // {@condition prone|XPHB}
        case .condition:
            guard let rules = conditionsAndDiseases.condition.first(named: name, source: source ?? "PHB")
            else { return nil }
            return .condition(rules)

        // {@disease cackle fever|XDMG}
        case .disease:
            guard let rules = conditionsAndDiseases.disease.first(named: name, source: source ?? "DMG")
            else { return nil }
            return .disease(rules)

        // {@language draconic|XPHB}
        case .language:
            guard let rules = languages.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .language(rules)

        // {@creature aboleth|XMM}
        case .monster:
            guard let creature = creatures.lazy.flatMap(\.contents).first(named: name, source: source ?? "MM")
            else { return nil }
            return .creature(creature)

        // {@sense blindsight|XPHB}
        case .sense:
            guard let rules = senses.sense.first(named: name, source: source ?? "PHB") else { return nil }
            return .sense(rules)

        // {@skill Acrobatics|XPHB}
        case .skill:
            guard let rules = skills.skill.first(named: name, source: source ?? "PHB") else { return nil }
            return .skill(rules)

        // {@spell fireball|XPHB}
        case .spell:
            guard let spell = spells.lazy.flatMap(\.contents).first(named: name, source: source ?? "PHB")
            else { return nil }
            return .spell(spell)

        // {@status concentration|XPHB}
        case .status:
            guard let rules = conditionsAndDiseases.status.first(named: name, source: source ?? "PHB")
            else { return nil }
            return .status(rules)

        // {@variantrule flanking|DMG}
        case .variantrule:
            guard let rule = rules.lazy.flatMap(\.contents).first(named: name, source: source ?? "DMG")
            else { return nil }
            return .rule(rule)

        default:
            return nil
        }
    }

    /// Replaces the content with that of a 5etools source directory.
    ///
    /// The content is left as it was if the directory can't be read.
    /// - Parameter directory: 5etools source directory.
    /// - Throws: ``LoadError`` for the first file that can't be read.
    func load(from directory: URL) async throws {
        isLoading = true
        defer { isLoading = false }

        // A directory chosen in the Open dialog can only be read between these calls.
        let isAccessing = directory.startAccessingSecurityScopedResource()
        defer {
            if isAccessing {
                directory.stopAccessingSecurityScopedResource()
            }
        }

        let loader = DataLoader(directory: directory)
        async let actions = loader.actions()
        async let conditionsAndDiseases = loader.conditionsAndDiseases()
        async let creatures = loader.creatures()
        async let languages = loader.languages()
        async let rules = loader.rules()
        async let senses = loader.senses()
        async let skills = loader.skills()
        async let spells = loader.spells()

        // Nothing is replaced until everything has been read.
        let content = try await (
            actions,
            conditionsAndDiseases,
            creatures,
            languages,
            rules,
            senses,
            skills,
            spells,
        )
        (
            self.actions,
            self.conditionsAndDiseases,
            self.creatures,
            self.languages,
            self.rules,
            self.senses,
            self.skills,
            self.spells,
        ) = content
    }
}

private extension Sequence where Element: PublishedContent {
    /// Returns the content with an identity.
    /// - Parameters:
    ///   - name: Name of the content, in any case.
    ///   - source: Source identifier the content comes from.
    /// - Returns: `nil` if there is no such content.
    func first(named name: String, source: String) -> Element? {
        let uid = UID(name, source: source)
        return first { $0.uid == uid }
    }
}
