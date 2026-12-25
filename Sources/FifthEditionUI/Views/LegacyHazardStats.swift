//
//  LegacyHazardStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy hazard's stats.
///
/// A ``LegacyHazardStats`` view displays the type and rating of a legacy hazard, in the format used in the 2014 5e
/// edition books.
///
/// ## Styling
/// The hazard's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// LegacyHazardStats(hazard: hazard)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyHazardStats: View {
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
        VStack(alignment: .leading, spacing: 4) {
            Text("\(hazard.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            // The type of a hazard that could be anywhere isn't printed.
            if hazard.type != .generic {
                Group {
                    if hazard.ratings.isEmpty {
                        Text(
                            "\(hazard.type, format: .hazardType(case: .sentence), style: markupStyle, locale: locale)",
                            bundle: .module,
                        )
                    } else {
                        let danger = hazard.type.formatted(.hazardType(case: .sentence).locale(locale))
                        Text(
                            "\(hazard.ratings, format: .threatRatings(memberStyle: .threatRating(case: .lowercased, danger: danger, threat: .trailing)), style: markupStyle, locale: locale)",
                            bundle: .module,
                        )
                    }
                }
                .foregroundStyle(Color.primary)
                .italic()
            }
        }
        .idealHeight()
    }
}

#Preview {
    let hazard = Hazard(
        name: "Quicksand",
        source: "DMG",
        reprintedAs: ["Quicksand|XDMG"],
        type: .wilderness,
        entries: [],
    )

    ScrollView {
        LegacyHazardStats(hazard: hazard)
            .tint(.statBlock)
            .padding()
    }
}
