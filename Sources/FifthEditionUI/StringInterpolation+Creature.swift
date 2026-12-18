//
//  StringInterpolation+Creature.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 6/14/26.
//

import FifthEdition
import SwiftUI

public extension LocalizedStringKey.StringInterpolation {
    // Each interpolation has the semantics of those in SwiftUI, so that the compiler extracts a `%@` argument for
    // it into the string catalog. An interpolation must append exactly one argument.

    // MARK: Alignments

    /// Appends a formatted ``FifthEdition/Creature/Alignment``.
    ///
    /// - Parameters:
    ///   - alignment: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ alignment: Creature.Alignment,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(alignment, format: .alignment(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Alignment``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - alignment: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ alignment: Creature.Alignment,
        format: Creature.Alignment.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(alignment)))
    }

    /// Appends a formatted ``FifthEdition/Creature/Alignments``.
    ///
    /// - Parameters:
    ///   - alignments: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ alignments: Creature.Alignments,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(alignments, format: .alignments(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Alignments``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - alignments: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ alignments: Creature.Alignments,
                                      format: Creature.Alignments.FormatStyle,
                                      style: any MarkupStyle,
                                      locale: Locale = .autoupdatingCurrent)
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(alignments)))
    }

    // MARK: Challenge

    /// Appends a formatted ``FifthEdition/Creature/Challenge``.
    ///
    /// - Parameters:
    ///   - challenge: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ challenge: Creature.Challenge,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(challenge, format: .challenge(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Challenge``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - challenge: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ challenge: Creature.Challenge,
        format: Creature.Challenge.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(challenge)))
    }

    /// Appends a formatted ``FifthEdition/Creature/Challenge/Encounter``.
    ///
    /// - Parameters:
    ///   - encounter: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ encounter: Creature.Challenge.Encounter,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(encounter, format: .challengeEncounter(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Challenge/Encounter``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - encounter: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ encounter: Creature.Challenge.Encounter,
                                      format: Creature.Challenge.Encounter.FormatStyle,
                                      style: any MarkupStyle,
                                      locale: Locale = .autoupdatingCurrent)
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(encounter)))
    }

    // MARK: Languages

    /// Appends a formatted ``FifthEdition/Creature/Languages``.
    ///
    /// - Parameters:
    ///   - languages: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ languages: Creature.Languages,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(languages, format: .languages(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Languages``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - languages: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ languages: Creature.Languages,
        format: Creature.Languages.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(languages)))
    }

    // MARK: Resources

    /// Appends a formatted ``FifthEdition/Creature/Resources``.
    ///
    /// - Parameters:
    ///   - resources: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resources: Creature.Resources,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(resources, format: .resources, style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Resources``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - resources: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ resources: Creature.Resources,
        format: Creature.Resources.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(resources)))
    }

    // MARK: SavingThrows

    /// Appends a formatted ``FifthEdition/Creature/SavingThrows``.
    ///
    /// - Parameters:
    ///   - savingThrows: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ savingThrows: Creature.SavingThrows,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(savingThrows, format: .savingThrows(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/SavingThrows``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - savingThrows: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(_ savingThrows: Creature.SavingThrows,
                                      format: Creature.SavingThrows.FormatStyle,
                                      style: any MarkupStyle,
                                      locale: Locale = .autoupdatingCurrent)
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(savingThrows)))
    }

    // MARK: Senses

    /// Appends a formatted ``FifthEdition/Creature/Sense``.
    ///
    /// - Parameters:
    ///   - sense: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sense: Creature.Sense,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(sense, format: .sense(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Sense``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sense: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sense: Creature.Sense,
        format: Creature.Sense.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(sense)))
    }

    /// Appends a formatted collection of ``FifthEdition/Creature/Sense`` values.
    ///
    /// - Parameters:
    ///   - senses: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(
        _ senses: C,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    )
        where C.Element == Creature.Sense
    {
        appendInterpolation(senses, format: .senses(), style: style, locale: locale)
    }

    /// Appends a collection of ``FifthEdition/Creature/Sense`` values, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - senses: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation<C: Collection & Equatable>(_ senses: C,
                                                                 format: Creature.Sense.ListFormatStyle<C>,
                                                                 style: any MarkupStyle,
                                                                 locale: Locale = .autoupdatingCurrent)
        where C.Element == Creature.Sense
    {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(senses)))
    }

    // MARK: Sizes

    /// Appends a formatted ``FifthEdition/Creature/Sizes``.
    ///
    /// - Parameters:
    ///   - sizes: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sizes: Creature.Sizes,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(sizes, format: .sizes(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Sizes``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sizes: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sizes: Creature.Sizes,
        format: Creature.Sizes.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(sizes)))
    }

    // MARK: Skills

    /// Appends a formatted ``FifthEdition/Creature/Skills``.
    ///
    /// - Parameters:
    ///   - skills: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ skills: Creature.Skills,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(skills, format: .skills(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Skills``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - skills: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ skills: Creature.Skills,
        format: Creature.Skills.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(skills)))
    }

    // MARK: Speeds

    /// Appends a formatted ``FifthEdition/Creature/Speeds``.
    ///
    /// - Parameters:
    ///   - speeds: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ speeds: Creature.Speeds,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(speeds, format: .speeds(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Speeds``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - speeds: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ speeds: Creature.Speeds,
        format: Creature.Speeds.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(speeds)))
    }

    // MARK: Types

    /// Appends a formatted ``FifthEdition/Creature/Types``.
    ///
    /// - Parameters:
    ///   - types: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ types: Creature.Types,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(types, format: .types(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Types``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - types: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ types: Creature.Types,
        format: Creature.Types.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(types)))
    }

    /// Appends a formatted ``FifthEdition/Creature/Sidekick``.
    ///
    /// - Parameters:
    ///   - sidekick: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sidekick: Creature.Sidekick,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(sidekick, format: .sidekick(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Sidekick``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - sidekick: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ sidekick: Creature.Sidekick,
        format: Creature.Sidekick.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(sidekick)))
    }

    // MARK: Tools

    /// Appends a formatted ``FifthEdition/Creature/Tools``.
    ///
    /// - Parameters:
    ///   - tools: Value to format.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tools: Creature.Tools,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(tools, format: .tools(), style: style, locale: locale)
    }

    /// Appends a ``FifthEdition/Creature/Tools``, formatted using the specified style.
    ///
    /// - Parameters:
    ///   - tools: Value to format.
    ///   - format: Format style to use.
    ///   - style: Markup style to display the formatted value in, usually that of the environment.
    ///   - locale: Locale to format the value in.
    @_semantics("swiftui.localized.appendInterpolation_@_specifier")
    mutating func appendInterpolation(
        _ tools: Creature.Tools,
        format: Creature.Tools.FormatStyle,
        style: any MarkupStyle,
        locale: Locale = .autoupdatingCurrent,
    ) {
        appendInterpolation(style.resolve(format.attributed.locale(locale).format(tools)))
    }
}

#Preview {
    ScrollView {
        VStack(alignment: .leading) {
            Text(verbatim: "Alignment")
                .font(.headline)
                .padding(.top, 8)
            Text("\(Creature.Alignment.chaoticGood, style: .default)")
            Text("\(Creature.Alignment.chaoticGood, format: .alignment(case: .lowercased), style: .default)")

            let alignmentChance = Creature.Alignment.alignment(.lawfulEvil, chance: 75)
            Text("\(alignmentChance, style: .default)")
            Text("\(alignmentChance, format: .alignment(case: .lowercased), style: .default)")

            let alignmentNote = Creature.Alignment.alignment(.chaoticEvil, note: "when fed after midnight")
            Text("\(alignmentNote, style: .default)")
            Text("\(alignmentNote, format: .alignment(case: .lowercased), style: .default)")

            Text(verbatim: "Alignments")
                .font(.headline)
                .padding(.top, 8)
            let alignments = Creature.Alignments(.anyChaotic)
            Text("\(alignments, style: .default)")
            Text("\(alignments, format: .alignments(case: .lowercased), style: .default)")

            let alignmentChoice = Creature.Alignments([.lawfulGood, .lawfulEvil], prefix: "Typically ")
            Text("\(alignmentChoice, style: .default)")
            Text("\(alignmentChoice, format: .alignments(case: .lowercased), style: .default)")

            Text(verbatim: "Challenge")
                .font(.headline)
                .padding(.top, 8)
            let challenge: Creature.Challenge = 15
            Text("\(challenge, style: .default)")
            Text("\(challenge, format: .challenge(detail: .expanded), style: .default)")

            let challengeLairModern = Creature.Challenge(6, lair: .xp(2900))
            let challengeLairLegacy = Creature.Challenge(6, lair: .cr(7))
            Text("\(challengeLairModern, style: .default)")
            Text("\(challengeLairLegacy, format: .challenge(detail: .expanded), style: .default)")

            let challengeCovenModern = Creature.Challenge(6, coven: .xp(2900))
            let challengeCovenLegacy = Creature.Challenge(6, coven: .cr(7))
            Text("\(challengeCovenModern, style: .default)")
            Text("\(challengeCovenLegacy, format: .challenge(detail: .expanded), style: .default)")

            Text(verbatim: "Challenge.Encounter")
                .font(.headline)
                .padding(.top, 8)
            let encounter = Creature.Challenge.Encounter(challengeRating: 7)
            Text("\(encounter, style: .default)")
            Text("\(encounter, format: .challengeEncounter(width: .wide), style: .default)")

            let encounterBoth = Creature.Challenge.Encounter(challengeRating: 7, experiencePoints: 2950)
            Text("\(encounterBoth, style: .default)")
            Text("\(encounterBoth, format: .challengeEncounter(width: .wide), style: .default)")

            let encounterXP = Creature.Challenge.Encounter(experiencePoints: 2950)
            Text("\(encounterXP, style: .default)")
            Text("\(encounterXP, format: .challengeEncounter(width: .wide), style: .default)")

            Text(verbatim: "Languages")
                .font(.headline)
                .padding(.top, 8)
            let languages = Creature.Languages([.common, .elvish], understood: [.draconic])
            Text("\(languages, style: .default)")
            Text("\(languages, format: .languages(case: .lowercased), style: .default)")

            let languagesCount = Creature.Languages(spoken: 2, understood: 3)
            Text("\(languagesCount, style: .default)")
            Text("\(languagesCount, format: .languages(case: .lowercased), style: .default)")

            let languagesWithTelepathy = Creature.Languages([.abyssal, .infernal],
                                                            plus: 1,
                                                            note: "usually Common",
                                                            telepathy: 60)
            Text("\(languagesWithTelepathy, style: .default)")
            Text("\(languagesWithTelepathy, format: .languages(case: .lowercased), style: .default)")

            Text(verbatim: "Resources")
                .font(.headline)
                .padding(.top, 8)
            let resources: Creature.Resources = [
                "Souls": "4d6 + 10",
                "Mana": 8,
            ]
            Text("\(resources, style: .default)")

            Text(verbatim: "SavingThrows")
                .font(.headline)
                .padding(.top, 8)
            let savingThrows: Creature.SavingThrows = [
                .strength: 3,
                .charisma: 4,
            ]
            Text("\(savingThrows, style: .default)")
            Text("\(savingThrows, format: .savingThrows(case: .lowercased), style: .default)")
            Text("\(savingThrows, format: .savingThrows(width: .standard), style: .default)")

            Text(verbatim: "Sense")
                .font(.headline)
                .padding(.top, 8)
            let sense = Creature.Sense.sense(.darkvision, range: 120)
            Text("\(sense, style: .default)")
            Text("\(sense, format: .sense(case: .lowercased), style: .default)")

            let senses: Set<Creature.Sense> = [
                .sense(.blindsight, range: 60),
                .sense(.tremorsense, range: 300, note: "while raging"),
            ]
            Text("\(senses, style: .default)")
            Text("\(senses, format: .senses(case: .lowercased), style: .default)")

            Text(verbatim: "Sidekick")
                .font(.headline)
                .padding(.top, 8)
            let sidekick = Creature.Sidekick(level: 4, type: .spellcaster, tags: ["wizard"])
            Text("\(sidekick, style: .default)")
            Text("\(sidekick, format: .sidekick(case: .lowercased), style: .default)")

            Text(verbatim: "Sizes")
                .font(.headline)
                .padding(.top, 8)
            let size = Creature.Sizes(.huge)
            Text("\(size, style: .default)")
            Text("\(size, format: .sizes(case: .lowercased), style: .default)")

            let sizes = Creature.Sizes([.small, .medium], note: "depending on age")
            Text("\(sizes, style: .default)")
            Text("\(sizes, format: .sizes(case: .lowercased), style: .default)")

            Text(verbatim: "Skills")
                .font(.headline)
                .padding(.top, 8)
            let skills: Creature.Skills = [
                .deception: .modifier(4),
                .intimidation: .modifier(3),
            ]
            Text("\(skills, style: .default)")
            Text("\(skills, format: .skills(case: .lowercased), style: .default)")

            let otherSkills = Creature.Skills(
                [
                    .deception: .modifier(4),
                    .intimidation: .modifier(3),
                ],
                other: [
                    .athletics: .modifier(2),
                    .acrobatics: .modifier(2),
                ],
            )
            Text("\(otherSkills, style: .default)")
            Text("\(otherSkills, format: .skills(case: .lowercased), style: .default)")

            Text(verbatim: "Speeds")
                .font(.headline)
                .padding(.top, 8)
            let walkingSpeed: Creature.Speeds = 30
            Text("\(walkingSpeed, style: .default)")
            Text("\(walkingSpeed, format: .speeds(case: .lowercased), style: .default)")

            let flySpeeds = Creature.Speeds(
                [
                    .walk: [30],
                    .fly: [40],
                ],
                canHover: true,
            )
            Text("\(flySpeeds, style: .default)")
            Text("\(flySpeeds, format: .speeds(case: .lowercased), style: .default)")

            let alternateSpeeds: Creature.Speeds = [
                .walk: [
                    30,
                    .speed(40, condition: "(in bear form)"),
                ],
                .climb: [
                    .speed(40, condition: "(in bear form)"),
                ],
            ]
            Text("\(alternateSpeeds, style: .default)")
            Text("\(alternateSpeeds, format: .speeds(case: .lowercased), style: .default)")

            let chooseSpeeds = Creature.Speeds([.walk: [30]],
                                               choose: [.climb, .fly],
                                               speed: 30,
                                               note: "(DM's choice)")
            Text("\(chooseSpeeds, style: .default)")
            Text("\(chooseSpeeds, format: .speeds(case: .lowercased), style: .default)")

            let hiddenSpeeds = Creature.Speeds(
                [
                    .walk: [.speed(30)],
                    .climb: [.speed(40)],
                    .fly: [.speed(40)],
                ],
                hidden: [.fly],
            )
            Text("\(hiddenSpeeds, style: .default)")
            Text("\(hiddenSpeeds, format: .speeds(case: .lowercased), style: .default)")

            Text(verbatim: "Tools")
                .font(.headline)
                .padding(.top, 8)
            let tools: Creature.Tools = [
                .brewersSupplies: .modifier(2),
                // FIXME: keep item?
//                .item(name: "Manacles", source: "XPHB"): .modifier(3),
            ]
            Text("\(tools, style: .default)")

            Text(verbatim: "Types")
                .font(.headline)
                .padding(.top, 8)
            let type = Creature.Types(.aberration)
            Text("\(type, style: .default)")
            Text("\(type, format: .types(case: .lowercased), style: .default)")

            let types = Creature.Types([.fiend, .monstrosity], note: "depending on time of day")
            Text("\(types, style: .default)")
            Text("\(types, format: .types(case: .lowercased), style: .default)")

            let typeTag = Creature.Types(.dragon, tags: ["chromatic"])
            Text("\(typeTag, style: .default)")
            Text("\(typeTag, format: .types(case: .lowercased), style: .default)")

            let typeSwarm = Creature.Types(.beast, swarmSize: .tiny)
            Text("\(typeSwarm, style: .default)")
            Text("\(typeSwarm, format: .types(case: .lowercased), style: .default)")
            Text("\(typeSwarm, format: .types(case: .lowercased, size: .lowercased), style: .default)")
        }
    }
    .padding()
}
