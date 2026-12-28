//
//  PsionicStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/26/26.
//

import FifthEdition
import SwiftUI

/// View displaying a psionic's stats.
///
/// A ``PsionicStats`` view displays the name of a psionic, followed by its order and type, such as "Avatar
/// Discipline". The two editions differ only in fonts, spacing, and the color of the order and type, so there is one
/// view for both.
///
/// ## Styling
/// The psionic's name uses the active ``tint(_:)`` color. The `statBlock` color can be used to apply the standard
/// coloring:
/// ```swift
/// PsionicStats(psionic: psionic)
///     .tint(.statBlock)
/// ```
///
/// The order and type are displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
///
/// ## Types from Homebrew
/// A psionic from homebrew may have a type of its own, which it knows only by its tag. Use the types in the metadata of
/// the homebrew to display its name:
/// ```swift
/// PsionicStats(psionic: psionic, types: homebrew.meta.psionicTypes)
/// ```
public struct PsionicStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Psionic to display.
    private let psionic: Psionic

    /// Types of psionics that homebrew defines.
    private let types: [Psionic.PsionicType: Homebrew.Meta.PsionicType]

    /// Edition whose format to display the psionic in.
    private let edition: Edition

    /// Creates a view of a psionic's stats.
    ///
    /// - Parameters:
    ///   - psionic: Psionic to display.
    ///   - types: Types of psionics that homebrew defines.
    ///   - edition: Edition whose format to display the psionic in, or `nil` for the edition inferred from the psionic.
    public init(
        psionic: Psionic,
        types: [Psionic.PsionicType: Homebrew.Meta.PsionicType] = [:],
        edition: Edition? = nil,
    ) {
        self.psionic = psionic
        self.types = types
        self.edition = edition ?? psionic.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            Text("\(psionic.name)", bundle: .module)
                .contentHeading(edition: edition)

            orderAndType
                .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                .italic()
        }
        .idealHeight()
    }

    /// Type of the psionic, with its order when that is printed.
    private var orderAndType: Text {
        let format = Psionic.PsionicType.FormatStyle.psionicType(names: types.mapValues(\.name))
        let type = types[psionic.type]

        // Talents are open to every order, so one from homebrew that has an order is still printed without it.
        return if let order = psionic.order, type?.hasOrder ?? (psionic.type != .talent) {
            if type?.isOrderInParentheses == true {
                Text(
                    "\(psionic.type, format: format, style: markupStyle, locale: locale) (\(order, style: markupStyle, locale: locale))",
                    bundle: .module,
                )
            } else {
                Text(
                    "\(order, style: markupStyle, locale: locale) \(psionic.type, format: format, style: markupStyle, locale: locale)",
                    bundle: .module,
                )
            }
        } else {
            Text("\(psionic.type, format: format, style: markupStyle, locale: locale)", bundle: .module)
        }
    }
}

#Preview("Inferred (Modern)") {
    let psionic = Psionic(
        name: "Crown of Despair",
        source: "UATheMysticClass",
        type: .discipline,
        order: .avatar,
    )

    ScrollView {
        PsionicStats(psionic: psionic)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let psionic = Psionic(
        name: "Crown of Despair",
        source: "UATheMysticClass",
        reprintedAs: ["Crown of Despair|HB"],
        type: .discipline,
        order: .avatar,
    )

    ScrollView {
        PsionicStats(psionic: psionic)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let psionic = Psionic(
        name: "Crown of Despair",
        source: "UATheMysticClass",
        reprintedAs: ["Crown of Despair|HB"],
        type: .discipline,
        order: .avatar,
    )

    ScrollView {
        PsionicStats(psionic: psionic, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let psionic = Psionic(
        name: "Crown of Despair",
        source: "UATheMysticClass",
        type: .discipline,
        order: .avatar,
    )

    ScrollView {
        PsionicStats(psionic: psionic, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Talent") {
    let psionic = Psionic(
        name: "Beacon",
        source: "UATheMysticClass",
        type: .talent,
    )

    ScrollView {
        PsionicStats(psionic: psionic)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Talent with an Order") {
    let psionic = Psionic(
        name: "Web Slinging",
        source: "HB",
        type: .talent,
        order: .nomad,
    )

    ScrollView {
        PsionicStats(psionic: psionic)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Types from Homebrew") {
    let types: [Psionic.PsionicType: Homebrew.Meta.PsionicType] = [
        .init(rawValue: "GD"): .init(
            name: "Greater Discipline",
            abbreviation: "G. Discipline",
            hasOrder: true,
            isOrderInParentheses: true,
        ),
        .init(rawValue: "TK"): .init(name: "Telekinesis", abbreviation: "Telek.", hasOrder: true),
    ]

    ScrollView {
        VStack(alignment: .leading, spacing: 16) {
            PsionicStats(
                psionic: Psionic(name: "Overthink", source: "HB", type: .init(rawValue: "GD"), order: .awakened),
                types: types,
            )

            PsionicStats(
                psionic: Psionic(
                    name: "Move the Remote",
                    source: "HB",
                    type: .init(rawValue: "TK"),
                    order: .init(rawValue: "1st-Order"),
                ),
                types: types,
            )
        }
        .tint(.statBlock)
        .padding()
    }
}
