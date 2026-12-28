//
//  EntryImage.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an image, with its title and credit below it.
///
/// The picture is displayed by the view that ``SwiftUICore/View/entryImage(content:)`` provides, in a space with the
/// proportions of the image. Without one only the title and credit are displayed, and nothing at all for an image that
/// has neither. The speaker of a comic is always without them.
struct EntryImage: View {
    /// Provider of the view displaying the picture.
    @Environment(\.entryImage) private var entryImage

    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Image to display.
    private let image: Entry.Image

    /// Creates a view displaying an image.
    /// - Parameter image: Image to display.
    init(_ image: Entry.Image) {
        self.image = image
    }

    var body: some View {
        if image.speakerEdge != nil {
            if let entryImage {
                picture(entryImage(image))
            }
        } else if entryImage != nil || image.title != nil || image.credit != nil {
            VStack(spacing: 4) {
                if let entryImage {
                    picture(entryImage(image))
                        // Pictures side by side in a gallery are level with each other.
                        .alignmentGuide(.pictureBottom) { $0[.bottom] }
                }

                if let title = image.title {
                    Text(markup: title, style: markupStyle, locale: locale)
                        .font(.callout)
                        // The title is already the description of a picture that doesn't have its own.
                        .accessibilityHidden(entryImage != nil && image.altText == nil)
                }

                if let credit = image.credit {
                    Text(markup: credit, style: markupStyle, locale: locale)
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            .multilineTextAlignment(.center)
            .frame(maxWidth: .infinity)
        }
    }

    /// Returns the view for the picture, in its space and with its description.
    /// - Parameter content: View displaying the picture.
    @ViewBuilder
    private func picture(_ content: AnyView) -> some View {
        let picture = EntryImageLayout(size: EntryImageSize(image)) {
            EntryImageRuler()

            // A stack is a single view, whatever it contains.
            ZStack { content }
        }
        .background(background)
        .clipped()

        if let description = image.altText ?? image.title {
            picture
                .accessibilityElement(children: .combine)
                .accessibilityLabel(Text(verbatim: description.formatted(.markup.locale(locale))))
                .accessibilityAddTraits(.isImage)
        } else {
            picture
        }
    }

    /// Color behind the picture, for one that is mostly transparent.
    private var background: Color {
        if image.expectsLightBackground == true {
            .white
        } else if image.expectsDarkBackground == true {
            .black
        } else {
            .clear
        }
    }
}

#Preview("Images") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryImage(.init(
                href: .path("adventure/map.webp"),
                title: "Map 1.1: The {@b Cellar}",
                credit: "A Cartographer",
                width: 1200,
                height: 800,
            ))

            EntryImage(.init(href: .path("adventure/small.webp"), title: "Small", width: 120, height: 80))

            EntryImage(.init(href: .path("adventure/tall.webp"), title: "Tall", width: 800, height: 2400))

            EntryImage(.init(
                href: .path("adventure/limited.webp"),
                title: "Limited",
                width: 1200,
                height: 800,
                maxWidth: 200,
            ))
        }
    }
    .entryImage { _ in
        LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 600)
    .padding()
}

#Preview("Without Size") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryImage(.init(href: .path("deities/eye.webp"), title: "Keeps the proportions of the view"))

            EntryImage(.init(href: .path("deities/eye.webp"), title: "Symbol of a deity", style: .deitySymbol))
        }
    }
    .entryImage { _ in
        Image(systemName: "eye")
            .resizable()
            .scaledToFit()
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .frame(width: 400, height: 600)
    .padding()
}

#Preview("Not Resizable") {
    ScrollView {
        EntryImage(.init(href: .path("adventure/small.webp"), title: "Clipped to its space", width: 80, height: 80))
    }
    .entryImage { _ in
        Image(systemName: "eye")
            .font(.system(size: 120))
    }
    .frame(width: 400, height: 200)
    .padding()
}

#Preview("With Background") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryImage(.init(
                href: .path("adventure/ink.webp"),
                title: "Light",
                width: 200,
                height: 120,
                expectsLightBackground: true,
            ))

            EntryImage(.init(
                href: .path("adventure/chalk.webp"),
                title: "Dark",
                width: 200,
                height: 120,
                expectsDarkBackground: true,
            ))
        }
    }
    .entryImage { image in
        Image(systemName: "scribble")
            .resizable()
            .scaledToFit()
            .foregroundStyle(image.expectsLightBackground == true ? .black : .white)
    }
    .frame(width: 400, height: 400)
    .padding()
}

#Preview("Without Picture") {
    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            EntryImage(.init(href: .path("adventure/map.webp"), title: "Map 1.1: The Cellar", credit: "A Cartographer"))

            EntryImage(.init(href: .path("adventure/untitled.webp")))
        }
    }
    .textSelection(.enabled)
    .tint(.statBlock)
    .padding()
}
