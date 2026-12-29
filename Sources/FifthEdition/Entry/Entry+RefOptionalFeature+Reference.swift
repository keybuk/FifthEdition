//
//  Entry+RefOptionalFeature+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry.RefOptionalFeature {
    /// Name of the optional feature, or the one to display in its place.
    var displayName: String {
        name ?? optionalFeature.name
    }

    /// Reference to the optional feature.
    ///
    /// This is the same reference that a tag for the optional feature in inline markup has, so an app can find it for
    /// both in the same way.
    var reference: MarkupReference {
        .content(.optionalFeature, name: optionalFeature.name, source: optionalFeature.source)
    }
}
