//
//  Language+Rules.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/14/26.
//

import MemberwiseInit

public extension Language {
    /// Rules for a language, as published in a source book.
    ///
    /// ## Parsing
    /// The collection of rules for languages in the 5etools data is obtained by parsing ``Languages`` and iterating
    /// the ``Languages/languages`` collection.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Rules: Equatable, Hashable, Sendable {
        // MARK: Name

        /// Name of the language.
        public var name: String

        // MARK: Source

        /// Source identifier these rules come from.
        public var source: String

        /// Page number in ``source``.
        public var page: Page?

        /// Whether these rules are present in SRD 5.1
        public var srd: Reference?

        /// Whether these rules are present in SRD 5.2
        public var srd52: Reference?

        /// Whether these rules are present in 5e/2014 Basic Rules.
        public var basicRules: Reference?

        /// Whether these rules are present in 5.5e/2024 Basic Rules
        public var basicRules2024: Reference?

        /// Whether these rules are from a legacy source.
        public var isLegacy: Bool = false

        /// Other sources that the rules come from.
        public var otherSources: Set<Citation> = []

        /// Sources that provide additional information about the language.
        public var additionalSources: Set<Citation> = []

        /// Sources that reference the language.
        public var referenceSources: Set<String> = []

        /// Where the rules are reprinted.
        public var reprintedAs: Set<Reprint> = []

        /// Edition that ``edition`` was set to, or `nil` when it is inferred.
        @Init(.public, label: "edition")
        var _edition: Edition?

        // MARK: Stats

        /// Those who typically speak the language.
        ///
        /// Each may contain inline markup, see <doc:Markup>.
        public var typicalSpeakers: [String] = []

        /// Where the language originates.
        ///
        /// May contain inline markup, see <doc:Markup>.
        public var origin: String?

        /// Script the language is written in.
        public var script: Script?

        /// Type of language.
        public var type: LanguageType?

        /// Names of the dialects of the language.
        ///
        /// Each may contain inline markup, see <doc:Markup>.
        public var dialects: Set<String> = []

        /// Paths or URLs of fonts for the language's script.
        public var fonts: [String] = []

        // MARK: Entry

        /// Descriptive text.
        public var entries: [Entry] = []

        // MARK: Media

        /// Whether there is lore about the language.
        public var hasFluff: Bool = false

        /// Whether there are images of the language.
        public var hasFluffImages: Bool = false
    }
}

extension Language.Rules: PublishedContent {
    /// Kind of content that this is.
    public static let entity: Entity = .language
}

extension Language.Rules: EditionStoring {}

extension Language.Rules: FluffProviding {
    /// Kind of content that the fluff of a language is.
    public static let fluffEntity: Entity = .languageFluff
}

public extension Language.Rules {
    /// Names of the dialects of the language, in the order that they are displayed.
    ///
    /// Dialects are in alphabetical order, whatever the case of their names.
    var sortedDialects: [String] {
        // Lowercasing of English game term not localized.
        dialects.sorted { ($0.lowercased(), $0) < ($1.lowercased(), $1) }
    }
}

public extension Language {
    /// Type of language.
    ///
    /// The type determines how available a language is to characters.
    enum LanguageType: String, CaseIterable, Codable, Sendable {
        /// Widespread language.
        case standard

        /// Less widespread language, as termed by the 2024 rules.
        case rare

        /// Less widespread language, as termed by the 2014 rules.
        case exotic

        /// Language taught only to members of a group.
        case secret
    }
}
