//
//  CreatureTemplate+PreservableProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension CreatureTemplate: CopyableContent {}

public extension CreatureTemplate {
    /// Property that a copy of a template takes from its parent only when ``Copy/preserve`` holds it.
    ///
    /// These describe one printing of a template, such as its page, which a copy printed somewhere else doesn't take
    /// by default. Some are properties a template doesn't have, which a copy can hold and which have no effect. Cases
    /// are in the order of the properties of ``Creature``.
    enum PreservableProperty: String, CaseIterable, Equatable, Hashable, Sendable {
        // These are the keys 5etools requires to be preserved for every type, including those that a template doesn't
        // have.

        /// ``CreatureTemplate/page``.
        case page

        /// ``CreatureTemplate/srd``.
        case srd

        /// ``CreatureTemplate/srd52``.
        case srd52

        /// ``CreatureTemplate/basicRules``.
        case basicRules

        /// ``CreatureTemplate/basicRules2024``.
        case basicRules2024

        /// Other sources of the template, which templates don't have.
        case otherSources

        /// Sources that reference the template, which templates don't have.
        case referenceSources

        /// ``CreatureTemplate/reprintedAs``.
        case reprintedAs

        /// Versions of the template, which templates don't have.
        case versions = "_versions"

        /// Whether the template has a token, which templates don't have.
        case hasToken

        /// Credit for the token of the template, which templates don't have.
        case tokenCredit

        /// Whether the token of the template is custom, which templates don't have.
        case isTokenCustom = "tokenCustom"

        /// Scale of the token of the template in Foundry, which templates don't have.
        case foundryTokenScale

        /// Other art of the template, which templates don't have.
        case art = "altArt"

        /// Whether the template has fluff, which templates don't have.
        case hasFluff

        /// Whether the template has fluff images, which templates don't have.
        case hasFluffImages
    }
}
