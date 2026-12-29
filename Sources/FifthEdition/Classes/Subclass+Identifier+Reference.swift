//
//  Subclass+Identifier+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Subclass.Identifier {
    /// Initialize from a reference to a subclass, or to a class with one of its subclasses selected.
    ///
    /// A source that the reference leaves out is the same as in the format of an identifier.
    ///
    /// - Parameter reference: Reference to a subclass. The result is `nil` for any other kind of reference, and for one
    ///   that doesn't give the class.
    init?(reference: MarkupReference) {
        switch reference {
        case let .subclass(name, className?, classSource, source):
            self.init(name, characterClass: UID(className, source: classSource ?? "PHB"), source: source ?? "PHB")
        case let .characterClass(name, source, subclassName?, subclassSource, _):
            self.init(
                subclassName,
                characterClass: UID(name, source: source ?? "PHB"),
                source: subclassSource ?? "PHB",
            )
        default:
            return nil
        }
    }

    /// Reference to the subclass.
    ///
    /// This is the same reference that a tag for the subclass in inline markup has, so an app can find the subclass for
    /// both in the same way.
    var reference: MarkupReference {
        .subclass(
            name: shortName,
            className: characterClass.name,
            classSource: characterClass.source,
            source: source,
        )
    }
}
