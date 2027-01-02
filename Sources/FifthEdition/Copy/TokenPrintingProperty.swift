//
//  TokenPrintingProperty.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

/// Property that describes one printing of some content that has a token, such as its page or its token.
///
/// Content printed somewhere else as a copy doesn't take these from its parent unless ``Copy/preserve`` holds them.
/// This is the ``CopyableContent/PreservableProperty`` of an ``Object`` and a ``Vehicle``.
public enum TokenPrintingProperty: String, CaseIterable, Equatable, Hashable, Sendable {
    // These are the keys 5etools requires to be preserved for every type, in the order of the properties of content.

    /// Page number in the source.
    case page

    /// Whether the content is present in SRD 5.1.
    case srd

    /// Whether the content is present in SRD 5.2.
    case srd52

    /// Whether the content is present in the 5e/2014 Basic Rules.
    case basicRules

    /// Whether the content is present in the 5.5e/2024 Basic Rules.
    case basicRules2024

    /// Other sources that the content comes from.
    case otherSources

    /// Sources that reference the content.
    case referenceSources

    /// Where the content is reprinted.
    case reprintedAs

    /// Whether the content has a token image.
    case hasToken

    /// Artist of the token image.
    case tokenCredit

    /// Whether the token image was made for the content.
    case tokenCustom

    /// Scale of the token in Foundry.
    case foundryTokenScale

    /// Whether there is lore about the content.
    case hasFluff

    /// Whether there are images of the content.
    case hasFluffImages
}
