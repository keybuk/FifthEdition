//
//  TrapStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a trap's stats in the format of its edition.
///
/// A ``TrapStats`` view displays a trap's stats with ``ModernTrapStats`` for the modern 5.5e (2024) edition, or with
/// ``LegacyTrapStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the trap unless another is given, so an app can present every trap in the
/// format of one edition:
/// ```swift
/// TrapStats(trap: trap, edition: .modern)
/// ```
///
/// ## Styling
/// The trap's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// TrapStats(trap: trap)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct TrapStats: View {
    /// Trap to display.
    private let trap: Trap

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a trap's stats.
    ///
    /// - Parameters:
    ///   - trap: Trap to display.
    ///   - edition: Edition whose format to display the trap in, or `nil` for the edition inferred from the trap.
    public init(trap: Trap, edition: Edition? = nil) {
        self.trap = trap
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? trap.inferredEdition {
        case .legacy: LegacyTrapStats(trap: trap)
        case .modern: ModernTrapStats(trap: trap)
        }
    }
}

#Preview("Inferred (Modern)") {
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
        TrapStats(trap: trap)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let trap = Trap(
        name: "Bear Trap",
        source: "XGE",
        reprintedAs: ["Bear Trap|HB"],
        type: .simple,
        ratings: [.init(.dangerous, levels: 1...4)],
        entries: [],
    )

    ScrollView {
        TrapStats(trap: trap)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let trap = Trap(
        name: "Bear Trap",
        source: "XGE",
        reprintedAs: ["Bear Trap|HB"],
        type: .simple,
        ratings: [.init(.dangerous, levels: 1...4)],
        entries: [],
    )

    ScrollView {
        TrapStats(trap: trap, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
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
        TrapStats(trap: trap, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
