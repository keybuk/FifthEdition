//
//  HazardStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a hazard's stats in the format of its edition.
///
/// A ``HazardStats`` view displays a hazard's stats with ``ModernHazardStats`` for the modern 5.5e (2024) edition,
/// or with ``LegacyHazardStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the hazard unless another is given, so an app can present every hazard in
/// the format of one edition:
/// ```swift
/// HazardStats(hazard: hazard, edition: .modern)
/// ```
///
/// ## Styling
/// The hazard's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring to these elements while still using the primary UI color for the values for higher contrast on a
/// display:
/// ```swift
/// HazardStats(hazard: hazard)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct HazardStats: View {
    /// Hazard to display.
    private let hazard: Hazard

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a hazard's stats.
    ///
    /// - Parameters:
    ///   - hazard: Hazard to display.
    ///   - edition: Edition whose format to display the hazard in, or `nil` for the edition inferred from the hazard.
    public init(hazard: Hazard, edition: Edition? = nil) {
        self.hazard = hazard
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? hazard.inferredEdition {
        case .legacy: LegacyHazardStats(hazard: hazard)
        case .modern: ModernHazardStats(hazard: hazard)
        }
    }
}

#Preview("Inferred (Modern)") {
    let hazard = Hazard(
        name: "Yellow Mold",
        source: "XDMG",
        ratings: [.init(.deadly, levels: 1...4), .init(.nuisance, levels: 5...10)],
        entries: [],
    )

    ScrollView {
        HazardStats(hazard: hazard)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let hazard = Hazard(
        name: "Quicksand",
        source: "DMG",
        reprintedAs: ["Quicksand|XDMG"],
        type: .wilderness,
        entries: [],
    )

    ScrollView {
        HazardStats(hazard: hazard)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let hazard = Hazard(
        name: "Quicksand",
        source: "DMG",
        reprintedAs: ["Quicksand|XDMG"],
        type: .wilderness,
        entries: [],
    )

    ScrollView {
        HazardStats(hazard: hazard, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let hazard = Hazard(
        name: "Yellow Mold",
        source: "XDMG",
        ratings: [.init(.deadly, levels: 1...4), .init(.nuisance, levels: 5...10)],
        entries: [],
    )

    ScrollView {
        HazardStats(hazard: hazard, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
