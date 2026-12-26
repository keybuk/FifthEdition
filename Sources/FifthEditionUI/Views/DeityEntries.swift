//
//  DeityEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/25/26.
//

import FifthEdition
import SwiftUI

/// View displaying a deity's symbol and description.
///
/// A ``DeityEntries`` view displays a picture of the deity's symbol, followed by its description. Many deities have
/// neither, and display nothing.
///
/// Together with ``DeityStats`` it makes a complete deity:
/// ```swift
/// VStack(alignment: .leading) {
///     DeityStats(deity: deity)
///     DeityEntries(deity: deity)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a deity's description in the same format, so the edition is accepted for
/// consistency with ``DeityStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
///
/// The picture is displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which only its title
/// and credit are.
public struct DeityEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Deity to display.
    private let deity: Deity

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a deity's symbol and description.
    ///
    /// - Parameters:
    ///   - deity: Deity to display.
    ///   - edition: Edition whose format to display the deity in, or `nil` for the edition inferred from the deity;
    ///     ignored, since both editions use the same format.
    public init(deity: Deity, edition: Edition? = nil) {
        self.deity = deity
        self.edition = edition
    }

    public var body: some View {
        let entries = deity.printedEntries(locale: locale)
        if !entries.isEmpty {
            EntryView(entries)
                .entryDepth(.inline)
                .padding(.top, 8)
        }
    }
}

#Preview {
    let deity = Deity(
        name: "Arawai",
        title: "Goddess of fertility",
        source: "ERLW",
        alignment: [.neutralGood],
        domains: [.life, .nature],
        pantheon: .eberron,
        entries: ["Arawai is the deity of {@b agriculture}, and of anything else that grows."],
        symbolImage: .init(href: .path("deities/arawai.webp"), title: "The Sovereign Host"),
    )

    ScrollView {
        VStack(alignment: .leading) {
            DeityStats(deity: deity)
            DeityEntries(deity: deity)
        }
        .entryImage { _ in
            Image(systemName: "leaf")
                .resizable()
                .scaledToFit()
        }
        .tint(.statBlock)
        .padding()
    }
}

#Preview("Adds to Another Deity") {
    let deity = Deity(
        name: "Bahgtru",
        title: "the Leg Breaker",
        source: "VGM",
        extensionOf: "Bahgtru|Orc|SCAG",
        alignment: [.chaoticEvil],
        domains: [.war],
        pantheon: .orc,
        entries: ["Bahgtru is strong, and that is most of what there is to say about him."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            DeityStats(deity: deity)
            DeityEntries(deity: deity)
        }
        .tint(.statBlock)
        .padding()
    }
}
