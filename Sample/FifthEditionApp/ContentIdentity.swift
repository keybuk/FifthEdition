//
//  ContentIdentity.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition

/// Identity of content, which no other content of its kind has.
enum ContentIdentity: Equatable, Hashable, Sendable {
    /// Card, which may share its name and source with a card of another set.
    case card(Card.Identifier)

    /// Deity, which may share its name and source with a deity of another pantheon.
    case deity(Deity.Identifier)

    /// Subclass, which may share its name and source with a subclass of another class.
    case subclass(Subclass.Identifier)

    /// Content that its name and source are enough to identify.
    case uid(UID)
}

extension CodableContent {
    /// Identity of the content.
    var identity: ContentIdentity {
        switch self {
        case let card as Card: .card(card.identifier)
        case let deity as Deity: .deity(deity.identifier)
        case let subclass as Subclass: .subclass(subclass.identifier)
        default: .uid(uid)
        }
    }
}
