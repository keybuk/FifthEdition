//
//  RulesEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying the rules for a condition, disease, sense, skill, or status.
///
/// A ``RulesEntry`` view displays the name of what the rules are for, followed by the rules text. Rules for a skill
/// also have the ability used for its checks beneath the name, and rules for a disease its type when it has one.
/// ```swift
/// ForEach(conditionsAndDiseases.condition, id: \.uid) { rules in
///     RulesEntry(rules)
/// }
/// ```
///
/// ## Styling
/// The name uses the active ``tint(_:)`` color. The rules text follows the styling of ``EntryView``, with inline
/// markup displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct RulesEntry: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Rules text.
    private let entries: [Entry]

    /// Stat displayed beneath the name, or `nil` when there is none.
    private let extraStat: ExtraStat?

    /// Name of what the rules are for.
    private let name: String

    /// Creates a view of the rules for a condition.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Condition.Rules) {
        entries = rules.entries
        extraStat = nil
        name = rules.name
    }

    /// Creates a view of the rules for a disease.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Disease.Rules) {
        entries = rules.entries
        extraStat = if let type = rules.type { .diseaseType(type) } else { nil }
        name = rules.name
    }

    /// Creates a view of the rules for a sense.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Sense.Rules) {
        entries = rules.entries
        extraStat = nil
        name = rules.name
    }

    /// Creates a view of the rules for a skill.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Skill.Rules) {
        entries = rules.entries
        extraStat = if let ability = rules.ability { .ability(ability) } else { nil }
        name = rules.name
    }

    /// Creates a view of the rules for a status.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Status.Rules) {
        entries = rules.entries
        extraStat = nil
        name = rules.name
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            Group {
                switch extraStat {
                case let .ability(ability):
                    Text("Ability: \(ability, style: markupStyle, locale: locale)", bundle: .module)
                case let .diseaseType(type):
                    Text("\(type.rawValue)", bundle: .module)
                case nil:
                    EmptyView()
                }
            }
            .foregroundStyle(Color.secondary)
            .italic()

            EntryView(entries)
                .entryDepth(.inline)
                .padding(.top, 8)
        }
    }
}

private extension RulesEntry {
    /// Stat displayed beneath the name of some rules.
    enum ExtraStat {
        /// Ability used for checks with a skill.
        case ability(Ability)

        /// Type of a disease.
        case diseaseType(Disease.DiseaseType)
    }
}

#Preview("Condition") {
    let rules = Condition.Rules(
        name: "Invisible",
        source: "XPHB",
        entries: [
            "While you have the Invisible condition, you experience the following effects.",
            .entries(.init(name: "Surprise", entries: [
                .string("If you're Invisible when you roll {@variantrule Initiative|XPHB}, you have "
                    + "{@variantrule Advantage|XPHB} on the roll."),
            ])),
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Disease") {
    let rules = Disease.Rules(
        name: "Cackle Fever",
        source: "XDMG",
        type: .magicalContagion,
        entries: [
            "While infected, the creature has the {@condition Poisoned|XPHB} condition and giggles.",
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Sense") {
    let rules = Sense.Rules(
        name: "Blindsight",
        source: "XPHB",
        entries: [
            "If you have Blindsight, you can see within a specific range without relying on physical sight.",
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Skill") {
    let rules = Skill.Rules(
        name: "Acrobatics",
        source: "XPHB",
        ability: .dexterity,
        entries: [
            "Stay on your feet in a tricky situation, or perform an acrobatic stunt.",
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Status") {
    let rules = Status.Rules(
        name: "Bloodied",
        source: "XPHB",
        entries: [
            "A creature is Bloodied while it has half its {@variantrule Hit Points|XPHB} or fewer remaining.",
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}
