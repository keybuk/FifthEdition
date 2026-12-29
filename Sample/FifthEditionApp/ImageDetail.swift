//
//  ImageDetail.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the picture of an image by itself, which can be panned and zoomed.
struct ImageDetail: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Whether the picture has been loaded, or can't be.
    @State private var isFinished = false

    /// Picture of the image, or `nil` when it hasn't been loaded.
    @State private var picture: CGImage?

    /// Image to display.
    private let image: Entry.Image

    /// Creates a view of the picture of an image.
    /// - Parameter image: Image to display.
    init(_ image: Entry.Image) {
        self.image = image
    }

    var body: some View {
        content
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(background)
            .navigationTitle(title)
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            #endif
            .task {
                if let url = image.href.url(relativeTo: .images) {
                    picture = try? await CGImage.load(from: url)
                }
                isFinished = true
            }
    }

    /// Picture, or what to show without it.
    @ViewBuilder
    private var content: some View {
        if let picture {
            ZoomableImage(picture)
                .accessibilityLabel(title)
        } else if isFinished {
            ContentUnavailableView("No Picture", systemImage: "photo")
        } else {
            ProgressView()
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

    /// Title of the image, or its description when it doesn't have one.
    private var title: Text {
        if let title = image.title ?? image.mapName ?? image.altText {
            Text(verbatim: title.formatted(.markup.locale(locale)))
        } else {
            Text("Image")
        }
    }
}

#Preview {
    ImageDetail(Entry.Image(href: .path("deities/FRHoF/Amaunator.webp"), title: "Amaunator", width: 850, height: 895))
}

#Preview("No Picture") {
    ImageDetail(Entry.Image(href: .path("deities/HB/Rat.webp")))
}
