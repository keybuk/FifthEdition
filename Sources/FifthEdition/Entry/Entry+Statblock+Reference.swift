//
//  Entry+Statblock+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Entry.Statblock {
    /// Kind of content that the statblock is for, or `nil` when neither ``tag`` nor ``prop`` gives one that is known.
    ///
    /// A statblock can have both, when ``prop`` is the kind of descriptive text for the content that ``tag`` refers
    /// to, and is for that text.
    var entity: Entity? {
        if let prop {
            return Entity(option: prop)
        }

        guard let tag else { return nil }

        return switch tag {
        // Content that takes more than a name and source to identify.
        case "card", "class", "classFeature", "deity", "subclass", "subclassFeature", "subclassFluff":
            Entity(option: tag)
        default: Entity(markupTag: tag)
        }
    }

    /// Reference to the content that the statblock is for.
    ///
    /// This is the same reference that a tag for the content in inline markup has, so an app can find the content for
    /// both in the same way. The source is `nil` when the statblock doesn't give one.
    ///
    /// A statblock that has been decoded always has a reference. One created without a name, or without a kind of
    /// content that is known, does not.
    var reference: MarkupReference? {
        guard let entity, let name = abbreviation ?? name else { return nil }

        return switch entity {
        case .card:
            .card(name: name, set: set, source: source)
        case .class:
            .characterClass(name: name, source: source, subclassName: nil, subclassSource: nil, feature: nil)
        case .classFeature:
            .classFeature(name: name, className: className, classSource: classSource, level: nil, source: source)
        case .deity:
            .deity(name: name, pantheon: pantheon, source: source)
        // Subclasses are identified by their short names, such as "Arcana" rather than "Arcana Domain (Cleric)".
        case .subclass:
            .subclass(name: shortName ?? name, className: className, classSource: classSource, source: source)
        case .subclassFeature:
            .subclassFeature(
                name: name,
                className: className,
                classSource: classSource,
                subclassName: shortName,
                subclassSource: nil,
                level: nil,
                source: source,
            )
        case .subclassFluff:
            .subclassFluff(name: shortName ?? name, className: className, classSource: classSource, source: source)
        default:
            .content(entity, name: name, source: source)
        }
    }
}
