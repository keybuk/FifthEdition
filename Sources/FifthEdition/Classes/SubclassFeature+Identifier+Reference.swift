//
//  SubclassFeature+Identifier+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension SubclassFeature.Identifier {
    /// Initialize from a reference to a subclass feature, such as one in inline markup.
    ///
    /// A source that the reference leaves out is the same as in the format of an identifier.
    ///
    /// - Parameter reference: Reference to a subclass feature. The result is `nil` for any other kind of reference, and
    ///   for one that doesn't give the class, the subclass, or the level.
    init?(reference: MarkupReference) {
        guard case let .subclassFeature(
            name,
            className?,
            classSource,
            subclassName?,
            subclassSource,
            level?,
            source,
        ) = reference
        else { return nil }

        let subclass = Subclass.Identifier(
            subclassName,
            characterClass: UID(className, source: classSource ?? "PHB"),
            source: subclassSource ?? "PHB",
        )
        self.init(name, subclass: subclass, level: level, source: source ?? subclass.source)
    }

    /// Reference to the feature.
    ///
    /// This is the same reference that a tag for the feature in inline markup has, so an app can find the feature for
    /// both in the same way.
    var reference: MarkupReference {
        .subclassFeature(
            name: name,
            className: subclass.characterClass.name,
            classSource: subclass.characterClass.source,
            subclassName: subclass.shortName,
            subclassSource: subclass.source,
            level: level,
            source: source,
        )
    }
}
