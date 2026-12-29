//
//  LibraryImage.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying the picture of an image within the text of content, which opens by itself when tapped.
struct LibraryImage: View {
    /// What the window is displaying.
    @Environment(Navigation.self) private var navigation

    /// Opens a window for the image.
    @Environment(\.openWindow) private var openWindow

    /// Whether the image can have a window, which it can't on iPhone.
    @Environment(\.supportsMultipleWindows) private var supportsMultipleWindows

    /// Image whose picture to display.
    private let image: Entry.Image

    /// Creates a view of the picture of an image.
    /// - Parameter image: Image whose picture to display.
    init(_ image: Entry.Image) {
        self.image = image
    }

    var body: some View {
        AsyncImage(url: image.href.url(relativeTo: .images)) { phase in
            switch phase {
            case let .success(picture):
                Button(action: open) {
                    picture
                        .resizable()
                        .scaledToFit()
                }
                .buttonStyle(.plain)
            case .failure:
                Image(systemName: "photo")
                    .foregroundStyle(.tertiary)
            default:
                ProgressView()
            }
        }
    }

    /// Opens the image in its own window, or over this one.
    private func open() {
        if supportsMultipleWindows {
            openWindow(value: image)
        } else {
            navigation.presentedImage = PresentedImage(image: image)
        }
    }
}

#Preview {
    LibraryImage(Entry.Image(href: .path("deities/FRHoF/Amaunator.webp"), width: 850, height: 895))
        .frame(width: 400, height: 400)
        .padding()
        .environment(Navigation())
}
