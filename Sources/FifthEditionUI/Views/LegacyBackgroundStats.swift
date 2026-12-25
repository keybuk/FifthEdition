//
//  LegacyBackgroundStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy background's stats.
///
/// A ``LegacyBackgroundStats`` view displays the name and prerequisites of a legacy background, in the format used
/// in the 2014 5e edition books.
///
/// ## Styling
/// The background's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// LegacyBackgroundStats(background: background)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyBackgroundStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Background to display.
    private let background: Background

    /// Creates a view of a background's stats.
    ///
    /// - Parameter background: Background to display.
    public init(background: Background) {
        self.background = background
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(background.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            if !background.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(background.prerequisites, format: .prerequisites(memberStyle: .prerequisite(case: .lowercased, kind: .hidden, level: .ordinal, minimum: .spelledOut, training: .proficiency)), style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.primary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let background = Background(
        name: "Knight of Solamnia",
        source: "DSotDQ",
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        LegacyBackgroundStats(background: background)
            .tint(.statBlock)
            .padding()
    }
}
