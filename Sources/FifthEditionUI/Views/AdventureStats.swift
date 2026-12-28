//
//  AdventureStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/28/26.
//

import FifthEdition
import SwiftUI

/// View displaying the details of an adventure.
///
/// An ``AdventureStats`` view displays the cover of the adventure above its name, followed by its author, date of
/// publication, storyline, and the character levels it is for. The two editions differ only in fonts, so there is one
/// view for both.
///
/// ## Styling
/// The adventure's name and the label of each detail use the active ``tint(_:)`` color. The `statBlock` color can
/// be used to apply the standard coloring to these elements while still using the primary UI color for the details
/// for higher contrast on a display:
/// ```swift
/// AdventureStats(adventure: adventure)
///     .tint(.statBlock)
/// ```
///
/// The picture of the cover is displayed by the view set by ``SwiftUICore/View/entryImage(content:)``, without which
/// only its credit is.
public struct AdventureStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Adventure to display.
    private let adventure: Adventure

    /// Edition whose format to display the adventure in.
    private let edition: Edition

    /// Creates a view of the details of an adventure.
    ///
    /// - Parameters:
    ///   - adventure: Adventure to display.
    ///   - edition: Edition whose format to display the adventure in, or `nil` for the edition inferred from it.
    public init(adventure: Adventure, edition: Edition? = nil) {
        self.adventure = adventure
        self.edition = edition ?? adventure.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            if let cover = adventure.coverImage {
                EntryImage(cover)
            }

            Text("\(adventure.name)", bundle: .module)
                .contentHeading(edition: edition)

            if let author = adventure.author {
                Stat("Author:", "\(author)")
            }

            Stat("Published:", "\(adventure.published, format: .dateTime.year().month(.wide).day().locale(locale))")

            Stat("Storyline:", "\(adventure.storyline.rawValue)")

            let level = adventure.level
            Stat("Level:", "\(level, format: .adventureLevel(label: .hidden), style: markupStyle, locale: locale)")
        }
        .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .now,
        author: "A Rat",
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        cover: .path("covers/RitC.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        AdventureStats(adventure: adventure)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .distantPast,
        author: "A Rat",
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        cover: .path("covers/RitC.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        AdventureStats(adventure: adventure)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .distantPast,
        author: "A Rat",
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        cover: .path("covers/RitC.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        AdventureStats(adventure: adventure, edition: .modern)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let adventure = Adventure(
        name: "Rats in the Cellar",
        id: "RitC",
        source: "RitC",
        group: .homebrew,
        published: .now,
        author: "A Rat",
        level: .range(1...2),
        storyline: .init(rawValue: "Vermin"),
        cover: .path("covers/RitC.webp"),
        coverCredit: "Another Rat",
    )

    ScrollView {
        AdventureStats(adventure: adventure, edition: .legacy)
            .entryImage { _ in
                LinearGradient(colors: [.indigo, .orange], startPoint: .top, endPoint: .bottom)
                    .aspectRatio(0.77, contentMode: .fit)
            }
            .tint(.statBlock)
            .padding()
    }
}
