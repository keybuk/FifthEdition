//
//  LegacyTrapStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a legacy trap's stats.
///
/// A ``LegacyTrapStats`` view displays the type, rating, trigger, duration, and haunt bonus of a legacy trap, in the
/// format used in the 2014 5e edition books.
///
/// ## Styling
/// The trap's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// LegacyTrapStats(trap: trap)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct LegacyTrapStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Trap to display.
    private let trap: Trap

    /// Creates a view of a trap's stats.
    ///
    /// - Parameter trap: Trap to display.
    public init(trap: Trap) {
        self.trap = trap
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("\(trap.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontDesign(.serif)
                .fontWeight(.semibold)
                .foregroundStyle(.tint)

            Group {
                if trap.ratings.isEmpty {
                    Text(
                        "\(trap.type, format: .trapType(case: .sentence), style: markupStyle, locale: locale)",
                        bundle: .module,
                    )
                } else {
                    let danger = trap.type.formatted(.trapType(case: .sentence).locale(locale))
                    Text(
                        "\(trap.ratings, format: .threatRatings(memberStyle: .threatRating(case: .lowercased, danger: danger, threat: .trailing)), style: markupStyle, locale: locale)",
                        bundle: .module,
                    )
                }
            }
            .foregroundStyle(Color.primary)
            .italic()

            // The trigger of a trap that is described in sections is one of them.
            if !trap.type.isDescribedInSections, let trigger = trap.trigger.first {
                if trigger.isText {
                    Stat("Trigger:", "\(entry: trigger, style: markupStyle, locale: locale)")
                    if trap.trigger.count > 1 {
                        EntryView(Array(trap.trigger.dropFirst()))
                    }
                } else {
                    EntryView(trap.trigger)
                }
            }

            if !trap.duration.isEmpty {
                Stat("Duration:", "\(trap.duration, style: markupStyle, locale: locale)")
            }

            if let hauntBonus = trap.hauntBonus {
                Stat("Haunt Bonus:", "\(hauntBonus, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }
}

#Preview {
    let trap = Trap(
        name: "Bear Trap",
        source: "XGE",
        reprintedAs: ["Bear Trap|HB"],
        type: .simple,
        ratings: [.init(.dangerous, levels: 1...4)],
        entries: [],
    )

    ScrollView {
        LegacyTrapStats(trap: trap)
            .tint(.statBlock)
            .padding()
    }
}
