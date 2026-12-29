//
//  Entry+Options.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/25.
//

import MemberwiseInit

public extension Entry {
    /// Set of options from which some may be chosen.
    @MemberwiseInit(.public, optionalsDefaultNil: true)
    struct Options: Equatable, Hashable, Sendable {
        /// Name, or heading, of the entry, which may contain inline markup.
        public var name: String?

        /// Source the entry is from.
        public var source: String?

        /// Page within the source.
        public var page: Page?

        /// Whether, or under which name, the entry is in the 5.1 SRD.
        public var inSrd: Reference?

        /// Whether, or under which name, the entry is in the 5.2 SRD.
        public var inSrd52: Reference?

        /// Whether the entry is in the 2014 Basic Rules.
        public var inBasicRules: Bool?

        /// Whether the entry is in the 2024 Basic Rules.
        public var inBasicRules2024: Bool?

        /// Identifier of the entry.
        public var id: String?

        /// Number of options that may be chosen as permanent features; `nil` for transient choices.
        public var count: Int?

        /// Style of the options, which are rendered as a list when it is ``List/Style/hangNoTitle``.
        public var style: List.Style?

        /// Options to choose from.
        public var entries: [Entry]
    }
}

extension Entry.Options: Entry.Common {}

public extension Entry.Options {
    /// Options in the order that they are displayed.
    ///
    /// Options are in the order of their names, with those that have no name after the rest. Options that have the
    /// same name, or no name, stay in the order of ``entries``.
    var sortedEntries: [Entry] {
        entries.enumerated()
            .sorted { lhs, rhs in
                switch (lhs.element.optionName, rhs.element.optionName) {
                case let (lhsName?, rhsName?) where lhsName != rhsName: lhsName < rhsName
                case (_?, nil): true
                case (nil, _?): false
                default: lhs.offset < rhs.offset
                }
            }
            .map(\.element)
    }
}

private extension Entry {
    /// Name that the entry is ordered by as an option.
    var optionName: String? {
        switch self {
        case let .entries(block), let .section(block): block.name
        case let .item(item), let .itemSub(item): item.name
        case let .refClassFeature(reference): reference.displayName
        case let .refFeat(reference): reference.displayName
        case let .refOptionalFeature(reference): reference.displayName
        case let .refSubclassFeature(reference): reference.displayName
        default: nil
        }
    }
}
