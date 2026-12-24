//
//  HazardEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a hazard's description.
///
/// A ``HazardEntries`` view displays a hazard's description.
///
/// Together with ``HazardStats`` it makes a complete hazard:
/// ```swift
/// VStack(alignment: .leading) {
///     HazardStats(hazard: hazard)
///     HazardEntries(hazard: hazard)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display a hazard's description in the same format, so the edition is accepted for
/// consistency with ``HazardStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct HazardEntries: View {
    /// Hazard to display.
    private let hazard: Hazard

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of a hazard's description.
    ///
    /// - Parameters:
    ///   - hazard: Hazard to display.
    ///   - edition: Edition whose format to display the hazard in, or `nil` for the edition
    ///     inferred from the hazard; ignored, since both editions use the same format.
    public init(hazard: Hazard, edition: Edition? = nil) {
        self.hazard = hazard
        self.edition = edition
    }

    public var body: some View {
        EntryView(hazard.entries)
            .entryDepth(.inline)
            .padding(.top, 8)
    }
}

#Preview {
    let hazard = Hazard(
        name: "Yellow Mold",
        source: "XDMG",
        ratings: [.init(.deadly, levels: 1...4), .init(.nuisance, levels: 5...10)],
        entries: ["Yellow mold grows in dark places, and one patch covers a 5-foot square."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            HazardStats(hazard: hazard)
            HazardEntries(hazard: hazard)
        }
        .tint(.statBlock)
        .padding()
    }
}
