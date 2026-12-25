//
//  ModernBackgroundStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern background's stats.
///
/// A ``ModernBackgroundStats`` view displays the name and prerequisites of a modern background, in the format used
/// in the 2024 5.5e edition books.
///
/// ## Styling
/// The background's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// ModernBackgroundStats(background: background)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernBackgroundStats: View {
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
        VStack(alignment: .leading) {
            Text("\(background.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            if !background.prerequisites.isEmpty {
                let prerequisites = Text(
                    "\(background.prerequisites, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
                Text("Prerequisite: \(prerequisites)", bundle: .module)
                    .foregroundStyle(Color.secondary)
                    .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let background = Background(
        name: "Knight of Solamnia",
        source: "HB",
        edition: .modern,
        prerequisites: [Prerequisite(campaigns: [.dragonlance])],
        entries: [],
    )

    ScrollView {
        ModernBackgroundStats(background: background)
            .tint(.statBlock)
            .padding()
    }
}
