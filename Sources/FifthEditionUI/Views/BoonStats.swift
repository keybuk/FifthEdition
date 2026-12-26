//
//  BoonStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying the heading of a boon.
///
/// A ``BoonStats`` view displays the name of a boon. Everything else printed about it is part of its description.
/// The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The boon's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring:
/// ```swift
/// BoonStats(boon: boon)
///     .tint(.statBlock)
/// ```
public struct BoonStats: View {
    /// Boon to display.
    private let boon: Boon

    /// Edition whose format to display the boon in.
    private let edition: Edition

    /// Creates a view of a boon's heading.
    ///
    /// - Parameters:
    ///   - boon: Boon to display.
    ///   - edition: Edition whose format to display the boon in, or `nil` for the edition inferred from the boon.
    public init(boon: Boon, edition: Edition? = nil) {
        self.boon = boon
        self.edition = edition ?? boon.edition
    }

    public var body: some View {
        Text("\(boon.name)", bundle: .module)
            .contentHeading(edition: edition)
            .idealHeight()
    }
}

#Preview("Inferred (Modern)") {
    let boon = Boon(
        name: "Demonic Boon of Balor",
        source: "MTF",
        type: .demonic,
        entries: [],
    )

    ScrollView {
        BoonStats(boon: boon)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let boon = Boon(
        name: "Demonic Boon of Orcus",
        source: "MTF",
        reprintedAs: ["Cult of Orcus|MPMM"],
        type: .demonic,
        entries: [],
    )

    ScrollView {
        BoonStats(boon: boon)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let boon = Boon(
        name: "Demonic Boon of Orcus",
        source: "MTF",
        reprintedAs: ["Cult of Orcus|MPMM"],
        type: .demonic,
        entries: [],
    )

    ScrollView {
        BoonStats(boon: boon, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let boon = Boon(
        name: "Demonic Boon of Balor",
        source: "MTF",
        type: .demonic,
        entries: [],
    )

    ScrollView {
        BoonStats(boon: boon, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
