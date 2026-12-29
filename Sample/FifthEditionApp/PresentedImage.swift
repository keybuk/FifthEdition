//
//  PresentedImage.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition

/// Image shown over the whole of a window, where it can't have its own.
struct PresentedImage: Equatable, Hashable, Identifiable, Sendable {
    /// Image to display.
    let image: Entry.Image

    /// Image, whose own identifier is optional.
    var id: Entry.Image {
        image
    }
}
