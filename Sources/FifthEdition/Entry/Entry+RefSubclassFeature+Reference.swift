//
//  Entry+RefSubclassFeature+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry.RefSubclassFeature {
    /// Name of the subclass feature, or the one to display in its place.
    var displayName: String {
        subclassFeature.name
    }

    /// Reference to the subclass feature.
    ///
    /// This is the same reference that a tag for the subclass feature in inline markup has, so an app can find it for
    /// both in the same way.
    var reference: MarkupReference {
        subclassFeature.reference
    }
}
