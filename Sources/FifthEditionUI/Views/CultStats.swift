//
//  CultStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying the heading of a cult.
///
/// A ``CultStats`` view displays the name of a cult. Everything else printed about it is part of its description.
/// The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The cult's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring:
/// ```swift
/// CultStats(cult: cult)
///     .tint(.statBlock)
/// ```
public struct CultStats: View {
    /// Cult to display.
    private let cult: Cult

    /// Edition whose format to display the cult in.
    private let edition: Edition

    /// Creates a view of a cult's heading.
    ///
    /// - Parameters:
    ///   - cult: Cult to display.
    ///   - edition: Edition whose format to display the cult in, or `nil` for the edition inferred from the cult.
    public init(cult: Cult, edition: Edition? = nil) {
        self.cult = cult
        self.edition = edition ?? cult.edition
    }

    public var body: some View {
        Text("\(cult.name)", bundle: .module)
            .contentHeading(edition: edition)
            .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
    let cult = Cult(
        name: "Cult of Zuggtmoy",
        source: "MPMM",
        type: .demonic,
        entries: [],
    )

    ScrollView {
        CultStats(cult: cult)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let cult = Cult(
        name: "Cult of Levistus",
        source: "MTF",
        reprintedAs: ["Cult of Levistus|HB"],
        type: .diabolical,
        entries: [],
    )

    ScrollView {
        CultStats(cult: cult)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let cult = Cult(
        name: "Cult of Levistus",
        source: "MTF",
        reprintedAs: ["Cult of Levistus|HB"],
        type: .diabolical,
        entries: [],
    )

    ScrollView {
        CultStats(cult: cult, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let cult = Cult(
        name: "Cult of Zuggtmoy",
        source: "MPMM",
        type: .demonic,
        entries: [],
    )

    ScrollView {
        CultStats(cult: cult, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
