//
//  Entry+RefClassFeature+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry.RefClassFeature {
    /// Name of the class feature, or the one to display in its place.
    var displayName: String {
        classFeature.name
    }

    /// Reference to the class feature.
    ///
    /// This is the same reference that a tag for the class feature in inline markup has, so an app can find it for both
    /// in the same way.
    var reference: MarkupReference {
        classFeature.reference
    }
}
