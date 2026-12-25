//
//  View+EntryImage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

extension EnvironmentValues {
    /// Provider of the views displaying the pictures of images, or `nil` when pictures aren't displayed.
    @SwiftUI.Entry var entryImage: EntryContentProvider<Entry.Image>?
}

public extension View {
    /// Sets the view that displays the picture of each image within this view.
    ///
    /// The entries of the books say where an image is, but FifthEdition doesn't load them. This modifier provides the
    /// view that does, which can be any view, for images at any depth within the entries:
    /// ```swift
    /// EntryView(entries)
    ///     .entryImage { image in
    ///         AsyncImage(url: image.href.url(relativeTo: baseURL)) { picture in
    ///             picture.resizable().scaledToFit()
    ///         } placeholder: {
    ///             Color.clear
    ///         }
    ///     }
    /// ```
    ///
    /// The view is given the space for the picture, which is reserved before it has loaded when the size of the image
    /// is known. The picture is never wider than the text, or larger than the image is or asks to be, and never taller
    /// than a little over half of the scroll view or window it is in. An image that doesn't have a size takes that of
    /// the view, up to the same limits, so the view should keep the proportions of the picture, and a placeholder that
    /// can be any size takes all of the space. Return a placeholder, rather than an empty view, for a picture that
    /// can't be displayed.
    ///
    /// The title and credit of the image are displayed below the picture, and its description for accessibility is
    /// already set. Without this modifier, only the title and credit are displayed.
    ///
    /// SwiftUI can't always tell that a closure hasn't changed, so the views of all of the images may be created again
    /// each time that the view using this modifier is updated. Use it high in the view hierarchy, away from state that
    /// changes often, and load the picture within the view returned rather than in the closure.
    ///
    /// - Parameter content: Closure that creates the view, which is passed the image to display.
    func entryImage(@ViewBuilder content: @escaping @MainActor (Entry.Image) -> some View) -> some View {
        environment(\.entryImage, EntryContentProvider(content: content))
    }
}
