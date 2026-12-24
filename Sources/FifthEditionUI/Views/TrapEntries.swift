//
//  TrapEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a trap's description.
///
/// A ``TrapEntries`` view displays a trap's description, followed by its sections when it is described in them.
///
/// Together with ``TrapStats`` it makes a complete trap:
/// ```swift
/// VStack(alignment: .leading) {
///     TrapStats(trap: trap)
///     TrapEntries(trap: trap)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a trap's description in the same format, so the edition is accepted for
/// consistency with ``TrapStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct TrapEntries: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Trap to display.
    private let trap: Trap

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a trap's description.
    ///
    /// - Parameters:
    ///   - trap: Trap to display.
    ///   - edition: Edition whose format to display the trap in, or `nil` for the edition
    ///     inferred from the trap; ignored, since both editions use the same format.
    public init(trap: Trap, edition: Edition? = nil) {
        self.trap = trap
        self.edition = edition
    }

    public var body: some View {
        EntryView(trap.printedEntries(locale: locale))
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let trap = Trap(
        name: "Bear Trap",
        source: "XGE",
        reprintedAs: ["Bear Trap|HB"],
        type: .simple,
        ratings: [.init(.dangerous, levels: 1...4)],
        entries: ["A bear trap resembles a set of iron jaws that springs shut."],
        trigger: ["A creature that steps on the bear trap triggers it."],
        effect: ["{@atk mw} {@hit 8} to hit, one creature. {@h}5 ({@damage 1d10}) piercing damage."],
        countermeasures: ["A successful {@dc 10} Wisdom ({@skill Perception}) check reveals the trap."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            TrapStats(trap: trap)
            TrapEntries(trap: trap)
        }
        .tint(.statBlock)
        .padding()
    }
}
