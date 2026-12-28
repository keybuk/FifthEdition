//
//  EntryGallery.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying a gallery of images side by side, in as many rows as they need.
///
/// Each image is displayed as it is outside of a gallery, with its title and credit below it, and has the same width as
/// the others.
struct EntryGallery: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Gallery to display.
    private let gallery: Entry.Gallery

    /// Creates a view displaying a gallery of images.
    /// - Parameter gallery: Gallery to display.
    init(_ gallery: Entry.Gallery) {
        self.gallery = gallery
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            if let name = gallery.name {
                Text(markup: name, style: markupStyle, locale: locale)
                    .bold()
            }

            EntryGalleryLayout(columnCount: 3) {
                ForEach(gallery.images.indices, id: \.self) { index in
                    EntryImage(gallery.images[index])
                }
            }
        }
    }
}

#Preview {
    ScrollView {
        EntryGallery(.init(name: "Maps", images: [
            .init(
                href: .path("a.webp"),
                title: "Map 1.1: The Cellar",
                credit: "A Cartographer",
                width: 1200,
                height: 800,
            ),
            .init(href: .path("b.webp"), title: "Player Version", width: 800, height: 1200),
            .init(
                href: .path("c.webp"),
                title: "A small map with a title that needs more than one line",
                credit: "Someone Else",
                width: 80,
                height: 80,
            ),
            .init(href: .path("d.webp"), credit: "No Title", width: 1200, height: 800),
        ]))
    }
    .entryImage { _ in
        LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 560, height: 600)
    .padding()
}

#Preview("Without Pictures") {
    ScrollView {
        EntryGallery(.init(images: [
            .init(href: .path("a.webp"), title: "Map 1.1: The Cellar", credit: "A Cartographer"),
            .init(href: .path("b.webp"), title: "Player Version"),
        ]))
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 200)
    .padding()
}
