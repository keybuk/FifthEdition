//
//  BackgroundEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a background's description.
///
/// A ``BackgroundEntries`` view displays the part of a background beneath its stats, which gives its proficiencies,
/// equipment, and feature.
///
/// Together with ``BackgroundStats`` it makes a complete background:
/// ```swift
/// VStack(alignment: .leading) {
///     BackgroundStats(background: background)
///     BackgroundEntries(background: background)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a background's description in the same format, so the edition is accepted for
/// consistency with ``BackgroundStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct BackgroundEntries: View {
    /// Background to display.
    private let background: Background

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a background's description.
    ///
    /// - Parameters:
    ///   - background: Background to display.
    ///   - edition: Edition whose format to display the background in, or `nil` for the edition
    ///     inferred from the background; ignored, since both editions use the same format.
    public init(background: Background, edition: Edition? = nil) {
        self.background = background
        self.edition = edition
    }

    public var body: some View {
        EntryView(background.entries)
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let background = Background(
        name: "Acolyte",
        source: "XPHB",
        edition: .modern,
        entries: [
            .list(.init(items: [
                .item(.init(name: "Ability Scores:", entry: "Intelligence, Wisdom, Charisma")),
                .item(.init(name: "Feat:", entry: "{@feat Magic Initiate|XPHB} (Cleric)")),
            ], style: .hangNoTitle)),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            BackgroundStats(background: background)
            BackgroundEntries(background: background)
        }
        .tint(.statBlock)
        .padding()
    }
}
