//
//  ModernHazardStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern hazard's stats.
///
/// A ``ModernHazardStats`` view displays the type and rating of a modern hazard, in the format used in the 2024 5.5e
/// edition books.
///
/// ## Styling
/// The hazard's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// ModernHazardStats(hazard: hazard)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernHazardStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Hazard to display.
    private let hazard: Hazard

    /// Creates a view of a hazard's stats.
    ///
    /// - Parameter hazard: Hazard to display.
    public init(hazard: Hazard) {
        self.hazard = hazard
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(hazard.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            // The type of a hazard that could be anywhere isn't printed.
            if hazard.type != .generic {
                Group {
                    if hazard.ratings.isEmpty {
                        Text("\(hazard.type, style: markupStyle, locale: locale)", bundle: .module)
                    } else {
                        let danger = hazard.type.formatted(.hazardType().locale(locale))
                        Text(
                            "\(hazard.ratings, format: .threatRatings(memberStyle: .threatRating(danger: danger)), style: markupStyle, locale: locale)",
                            bundle: .module,
                        )
                    }
                }
                .foregroundStyle(Color.secondary)
                .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let hazard = Hazard(
        name: "Yellow Mold",
        source: "XDMG",
        ratings: [.init(.deadly, levels: 1...4), .init(.nuisance, levels: 5...10)],
        entries: [],
    )

    ScrollView {
        ModernHazardStats(hazard: hazard)
            .tint(.statBlock)
            .padding()
    }
}
