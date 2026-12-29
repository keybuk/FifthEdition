//
//  ClassFeature+Identifier+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension ClassFeature.Identifier {
    /// Initialize from a reference to a class feature, such as one in inline markup.
    ///
    /// A source that the reference leaves out is the same as in the format of an identifier.
    ///
    /// - Parameter reference: Reference to a class feature. The result is `nil` for any other kind of reference, and
    ///   for one that doesn't give the class or the level.
    init?(reference: MarkupReference) {
        guard case let .classFeature(name, className?, classSource, level?, source) = reference else { return nil }
        let characterClass = UID(className, source: classSource ?? "PHB")
        self.init(name, characterClass: characterClass, level: level, source: source ?? characterClass.source)
    }

    /// Reference to the feature.
    ///
    /// This is the same reference that a tag for the feature in inline markup has, so an app can find the feature for
    /// both in the same way.
    var reference: MarkupReference {
        .classFeature(
            name: name,
            className: characterClass.name,
            classSource: characterClass.source,
            level: level,
            source: source,
        )
    }
}

extension ClassFeature.Identifier {
    /// Returns the inline markup of a tag for the feature, see <doc:Markup>.
    /// - Parameter text: Text to display, or `nil` for the name of the feature.
    /// - Returns: Tag that has the ``reference`` to the feature.
    func tag(text: String? = nil) -> String {
        let arguments = [name, characterClass.name, characterClass.source, String(level), source, text ?? name]
        return "{@classFeature \(arguments.joined(separator: "|"))}"
    }
}
