//
//  ModernTrapStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern trap's stats.
///
/// A ``ModernTrapStats`` view displays the type, rating, trigger, duration, and haunt bonus of a modern trap, in the
/// format used in the 2024 5.5e edition books.
///
/// ## Styling
/// The trap's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// ModernTrapStats(trap: trap)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernTrapStats: View {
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
        VStack(alignment: .leading) {
            Text("\(trap.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            Group {
                if trap.ratings.isEmpty {
                    Text("\(trap.type, style: markupStyle, locale: locale)", bundle: .module)
                } else {
                    let danger = trap.type.formatted(.trapType().locale(locale))
                    Text(
                        "\(trap.ratings, format: .threatRatings(memberStyle: .threatRating(danger: danger)), style: markupStyle, locale: locale)",
                        bundle: .module,
                    )
                }
            }
            .foregroundStyle(Color.secondary)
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
        name: "Rolling Stone",
        source: "XDMG",
        type: .general,
        ratings: [.init(.deadly, levels: 11...16), .init(.nuisance, levels: 17...20)],
        duration: [.init(.special, condition: "Until the stone stops rolling")],
        entries: [],
        trigger: ["A creature moves onto a pressure plate"],
    )

    ScrollView {
        ModernTrapStats(trap: trap)
            .tint(.statBlock)
            .padding()
    }
}
