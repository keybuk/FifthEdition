//
//  LibraryImage.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/27/26.
//

import FifthEdition
import SwiftUI

/// View displaying the picture of an image within the text of content.
struct LibraryImage: View {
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
                picture
                    .resizable()
                    .scaledToFit()
            case .failure:
                Image(systemName: "photo")
                    .foregroundStyle(.tertiary)
            default:
                ProgressView()
            }
        }
    }
}

#Preview {
    LibraryImage(Entry.Image(href: .path("deities/FRHoF/Amaunator.webp"), width: 850, height: 895))
        .frame(width: 400, height: 400)
        .padding()
}
