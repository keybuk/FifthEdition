//
//  Entry+RefFeat+Reference.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

public extension Entry.RefFeat {
    /// Name of the feat, or the one to display in its place.
    var displayName: String {
        name ?? feat.name
    }

    /// Reference to the feat.
    ///
    /// This is the same reference that a tag for the feat in inline markup has, so an app can find it for both in
    /// the same way.
    var reference: MarkupReference {
        .content(.feat, name: feat.name, source: feat.source)
    }
}
