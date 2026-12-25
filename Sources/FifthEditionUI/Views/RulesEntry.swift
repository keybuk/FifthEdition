//
//  RulesEntry.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

import FifthEdition
import SwiftUI

/// View displaying a rule, or the rules for an action, condition, disease, language, sense, skill, status, or the
/// property or mastery property of an item.
///
/// A ``RulesEntry`` view displays the name of what the rules are for, followed by the rules text. Rules for a skill
/// also have the ability used for its checks beneath the name, rules for a disease its type when it has one, and rules
/// for an action the time that it takes. The text for an action is followed by the optional rule that adds it to the
/// game, and the other actions to read about. A rule has its type beneath the name.
/// The rules for a language have its type, speakers, origin, and script beneath the name, and its dialects after the
/// text.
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

    /// Depth of the headings within the rules text.
    private let depth: EntryDepth

    /// Rules text.
    private let entries: [Entry]

    /// Stat displayed beneath the name, or `nil` when there is none.
    private let extraStat: ExtraStat?

    /// Text displayed after the rules, or `nil` when there is none.
    private let followUp: FollowUp?

    /// Rules for a language to display the stats of, or `nil` when there are none.
    private let language: Language.Rules?

    /// Name of what the rules are for.
    private let name: String

    /// Creates a view of the rules for an action.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Action.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = if !rules.time.isEmpty { .activationTimes(rules.time) } else { nil }
        followUp = .action(optionalRule: rules.optionalRule, seeAlso: rules.seeAlso)
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a condition.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Condition.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = nil
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a disease.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Disease.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = if let type = rules.type { .diseaseType(type) } else { nil }
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a mastery property.
    /// - Parameter rules: Rules to display.
    public init(_ rules: ItemMastery.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = nil
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a property of an item.
    /// - Parameter rules: Rules to display.
    public init(_ rules: ItemProperty.Rules) {
        depth = .inline
        // The text has the name as its heading, which is already displayed above it.
        entries = if case let .entries(value) = rules.entries.first, rules.entries.count == 1,
                     value.name == rules.name
        {
            value.entries
        } else {
            rules.entries
        }
        extraStat = nil
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a language.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Language.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = if let type = rules.type { .languageType(type) } else { nil }

        let hasStats = !rules.typicalSpeakers.isEmpty || rules.origin != nil || rules.script != nil
        language = if hasStats { rules } else { nil }
        followUp = if !rules.dialects.isEmpty {
            .dialects(rules.sortedDialects)
        } else if !hasStats, rules.entries.isEmpty {
            .noInformation
        } else {
            nil
        }

        name = rules.name
    }

    /// Creates a view of a rule.
    /// - Parameter rule: Rule to display.
    public init(_ rule: Rule) {
        // Rules are long enough for headings with lines of their own, which are larger in a rule that is a section of
        // a book.
        depth = if rule.entryType == "section" { .title } else { .subtitle }
        entries = rule.entries
        extraStat = if let type = rule.type { .ruleType(type) } else { nil }
        followUp = nil
        language = nil
        name = rule.name
    }

    /// Creates a view of the rules for a sense.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Sense.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = nil
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a skill.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Skill.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = if let ability = rules.ability { .ability(ability) } else { nil }
        followUp = nil
        language = nil
        name = rules.name
    }

    /// Creates a view of the rules for a status.
    /// - Parameter rules: Rules to display.
    public init(_ rules: Status.Rules) {
        depth = .inline
        entries = rules.entries
        extraStat = nil
        followUp = nil
        language = nil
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
                case let .activationTimes(times):
                    Text("\(times, style: markupStyle, locale: locale)", bundle: .module)
                case let .diseaseType(type):
                    Text("\(type.rawValue)", bundle: .module)
                case let .languageType(type):
                    Text("\(type, style: markupStyle, locale: locale)", bundle: .module)
                case let .ruleType(type):
                    Text("\(type, style: markupStyle, locale: locale)", bundle: .module)
                case nil:
                    EmptyView()
                }
            }
            .foregroundStyle(Color.secondary)
            .italic()

            if let language {
                LanguageStats(language)
                    .padding(.top, 8)
            }

            // Most languages have no text of their own.
            if !entries.isEmpty {
                EntryView(entries)
                    .entryDepth(depth)
                    .padding(.top, 8)
            }

            Group {
                switch followUp {
                case let .action(optionalRule, seeAlso):
                    Group {
                        if let optionalRule {
                            Text(
                                "This action is an optional addition to the game, from the rule \(optionalRule, format: .uid(.variantrule), style: markupStyle, locale: locale).",
                                bundle: .module,
                            )
                        }

                        if !seeAlso.isEmpty {
                            Text(
                                "See also: \(seeAlso, format: .uids(.action), style: markupStyle, locale: locale).",
                                bundle: .module,
                            )
                        }
                    }
                    .foregroundStyle(Color.secondary)
                    .italic()
                case let .dialects(dialects):
                    let dialects = dialects.formatted(.list(type: .and, width: .narrow).locale(locale))
                    Text(
                        "This language is a family which includes the following dialects: \(markup: dialects, style: markupStyle, locale: locale). Creatures that speak different dialects of the same language can communicate with one another.",
                        bundle: .module,
                    )
                case .noInformation:
                    Text("No information available.", bundle: .module)
                        .foregroundStyle(Color.secondary)
                        .italic()
                case nil:
                    EmptyView()
                }
            }
            .padding(.top, 8)
        }
        .idealHeight()
    }
}

private extension RulesEntry {
    /// Stat displayed beneath the name of some rules.
    enum ExtraStat {
        /// Ability used for checks with a skill.
        case ability(Ability)

        /// Times that an action can take.
        case activationTimes(Set<ActivationTime>)

        /// Type of a disease.
        case diseaseType(Disease.DiseaseType)

        /// Type of a language.
        case languageType(Language.LanguageType)

        /// Type of a rule.
        case ruleType(Rule.RuleType)
    }

    /// Text displayed after some rules.
    enum FollowUp {
        /// Optional rule that an action comes from, if any, and the other actions to read about.
        case action(optionalRule: UID?, seeAlso: [UID])

        /// Names of the dialects of a language, in the order that they are displayed.
        case dialects([String])

        /// Nothing more is known about a language than its name.
        case noInformation
    }
}

#Preview("Action") {
    let rules = Action.Rules(
        name: "Shove Aside",
        source: "DMG",
        optionalRule: "Action Options|DMG",
        seeAlso: ["Shove|PHB", "Attack|PHB"],
        time: [ActivationTime(.action, number: 1)],
        entries: [
            "A creature can use the {@action Shove|PHB} attack to push a target to the side, rather than away.",
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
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

#Preview("Item Mastery") {
    let rules = ItemMastery.Rules(
        name: "Graze",
        source: "XPHB",
        entries: ["If your attack roll with this weapon misses a creature, you can deal damage to that creature."],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Item Property") {
    let rules = ItemProperty.Rules(
        name: "Reach",
        source: "XPHB",
        property: .reach,
        entries: [
            .entries(.init(name: "Reach", entries: [
                "A Reach weapon adds 5 feet to your reach when you attack with it.",
            ])),
        ],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Language") {
    let rules = Language.Rules(
        name: "Primordial",
        source: "PHB",
        typicalSpeakers: ["{@filter Elementals|bestiary|type=elemental}"],
        script: Script("Dwarvish"),
        type: .exotic,
        dialects: ["Auran", "Aquan", "Ignan", "Terran"],
    )

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Language Without Information") {
    let rules = Language.Rules(name: "Kraul", source: "GGR")

    ScrollView {
        RulesEntry(rules)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Rule") {
    let rule = Rule(
        name: "Flanking",
        source: "DMG",
        type: .optional,
        entries: [
            "This rule gives combatants a simple way to help each other, by standing on either side of an enemy.",
            .entries(.init(name: "Flanking on Squares", entries: [
                "Draw a line between the centers of the spaces of the two creatures.",
            ])),
        ],
    )

    ScrollView {
        RulesEntry(rule)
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
