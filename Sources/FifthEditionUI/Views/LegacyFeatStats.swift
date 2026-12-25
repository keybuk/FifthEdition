//
//  LegacyFeatStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy feat's stats.
///
/// A ``LegacyFeatStats`` view displays the category and prerequisites of a legacy feat, in the format used in the
/// 2014 5e edition books.
///
/// ## Styling
/// The feat's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// LegacyFeatStats(feat: feat)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyFeatStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Feat to display.
    private let feat: Feat

    /// Creates a view of a feat's stats.
    ///
    /// - Parameter feat: Feat to display.
    public init(feat: Feat) {
        self.feat = feat
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(feat.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            let prerequisites = Text(
                "\(feat.prerequisites, format: .prerequisites(memberStyle: .prerequisite(case: .lowercased, kind: .hidden, level: .ordinal, minimum: .spelledOut, training: .proficiency)), style: markupStyle, locale: locale)",
                bundle: .module,
            )

            let line: Text? = switch (feat.category, feat.prerequisites.isEmpty) {
            case let (category?, true):
                Text("\(category, style: markupStyle, locale: locale)", bundle: .module)
            case let (category?, false):
                Text(
                    "\(category, style: markupStyle, locale: locale) (Prerequisite: \(prerequisites))",
                    bundle: .module,
                )
            case (nil, false):
                Text("Prerequisite: \(prerequisites)", bundle: .module)
            case (nil, true):
                nil
            }

            if let line {
                line
                    .foregroundStyle(Color.primary)
                    .italic()
            }

            if let repeatable = feat.repeatable, !repeatable.isHidden {
                if let note = repeatable.note {
                    Stat("Repeatable:", "\(markup: note, style: markupStyle, locale: locale)")
                } else {
                    Stat("Repeatable:", "Yes")
                }
            }
        }
        .idealHeight()
    }
}

#Preview {
    let feat = Feat(
        name: "Great Weapon Master",
        source: "PHB",
        reprintedAs: ["Great Weapon Master|XPHB"],
        prerequisites: [Prerequisite(level: 4, abilities: [[.strength: 13]])],
    )

    ScrollView {
        LegacyFeatStats(feat: feat)
            .tint(.statBlock)
            .padding()
    }
}
