//
//  DeityStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/25/26.
//

import FifthEdition
import SwiftUI

/// View displaying a deity's stats.
///
/// A ``DeityStats`` view displays the name and title of a deity, followed by a line for each of its properties, such
/// as its alignment and domains, sorted by label. The two editions differ only in fonts, so there is one view for both.
///
/// ## Styling
/// The deity's name and the label of each property use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// DeityStats(deity: deity)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct DeityStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Deity to display.
    private let deity: Deity

    /// Edition whose format to display the deity in.
    private let edition: Edition

    /// Creates a view of a deity's stats.
    ///
    /// - Parameters:
    ///   - deity: Deity to display.
    ///   - edition: Edition whose format to display the deity in, or `nil` for the edition inferred from the deity.
    public init(deity: Deity, edition: Edition? = nil) {
        self.deity = deity
        self.edition = edition ?? deity.edition
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: edition == .legacy ? 4 : nil) {
            heading
                .font(.title.lowercaseSmallCaps())
                .fontDesign(edition == .legacy ? .serif : nil)
                .fontWeight(edition == .legacy ? .semibold : .bold)
                .foregroundStyle(.tint)

            ForEach(deity.printedProperties, id: \.self) { property in
                stat(for: property)
            }
        }
        .idealHeight()
    }

    /// Name of the deity, followed by its title when it has one.
    private var heading: Text {
        if let title = deity.title {
            Text("\(deity.name), \(title, format: .deityTitle, style: markupStyle, locale: locale)", bundle: .module)
        } else {
            Text("\(deity.name)", bundle: .module)
        }
    }

    /// Returns the line for a property.
    /// - Parameter property: Property to display.
    /// - Returns: View displaying the label and value of the property.
    @ViewBuilder
    private func stat(for property: Deity.PrintedProperty) -> some View {
        switch property {
        case let .alignment(alignment):
            Stat("Alignment:", "\(alignment, style: markupStyle, locale: locale)")
        case let .alternateNames(names):
            let names = names.formatted(.list(type: .and, width: .narrow).locale(locale))
            Stat("Alternate Names:", "\(markup: names, style: markupStyle, locale: locale)")
        case let .category(category):
            Stat("Category:", "\(markup: category, style: markupStyle, locale: locale)")
        case let .custom(name, value):
            Stat("\(name):", "\(value, style: markupStyle, locale: locale)")
        case let .dogma(dogma):
            Stat("Dogma:", "\(markup: dogma, style: markupStyle, locale: locale)")
        case let .domains(domains):
            Stat("Domains:", "\(domains, style: markupStyle, locale: locale)")
        case let .favoredWeapons(weapons):
            Stat("Favored Weapons:", "\(markup: weapons, style: markupStyle, locale: locale)")
        case let .pantheon(pantheon):
            Stat("Pantheon:", "\(pantheon.rawValue)")
        case let .plane(plane):
            Stat("Home Plane:", "\(markup: plane, style: markupStyle, locale: locale)")
        case let .province(province):
            Stat("Province:", "\(markup: province, style: markupStyle, locale: locale)")
        case let .symbol(symbol):
            Stat("Symbol:", "\(markup: symbol, style: markupStyle, locale: locale)")
        case let .worshipers(worshipers):
            Stat("Typical Worshipers:", "\(markup: worshipers, style: markupStyle, locale: locale)")
        }
    }
}

#Preview("Inferred (Modern)") {
    let deity = Deity(
        name: "Arawai",
        title: "Goddess of fertility",
        source: "HB",
        alignment: [.neutralGood],
        category: "The Sovereign Host",
        domains: [.life, .nature],
        pantheon: .eberron,
        symbol: "Sheaf of wheat tied with green ribbon {@i or} bronze dragon",
    )

    ScrollView {
        DeityStats(deity: deity)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let deity = Deity(
        name: "Arawai",
        title: "Goddess of fertility",
        source: "ERLW",
        reprintedAs: ["Arawai|EFA"],
        alignment: [.neutralGood],
        category: "The Sovereign Host",
        domains: [.life, .nature],
        pantheon: .eberron,
        symbol: "Sheaf of wheat tied with green ribbon {@i or} bronze dragon",
    )

    ScrollView {
        DeityStats(deity: deity)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let deity = Deity(
        name: "Arawai",
        title: "Goddess of fertility",
        source: "ERLW",
        alignment: [.neutralGood],
        category: "The Sovereign Host",
        domains: [.life, .nature],
        pantheon: .eberron,
        symbol: "Sheaf of wheat tied with green ribbon {@i or} bronze dragon",
    )

    ScrollView {
        DeityStats(deity: deity, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let deity = Deity(
        name: "Arawai",
        title: "Goddess of fertility",
        source: "ERLW",
        alignment: [.neutralGood],
        category: "The Sovereign Host",
        domains: [.life, .nature],
        pantheon: .eberron,
        symbol: "Sheaf of wheat tied with green ribbon {@i or} bronze dragon",
    )

    ScrollView {
        DeityStats(deity: deity, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Every Property") {
    let deity = Deity(
        name: "Bane",
        title: "God of tyranny",
        alternateNames: ["The Black Hand", "The Lord of Darkness"],
        source: "HB",
        alignment: [.lawfulEvil],
        category: "The Dead Three",
        customProperties: ["Favored Animal": "{@creature Wolf|MM}", "Accepts Tribute": true, "Rank": 3],
        dogma: "Obey those above you, and be obeyed by those below.",
        domains: [.war, .order],
        favoredWeapons: "Morningstar",
        pantheon: .forgottenRealms,
        plane: "Acheron (Avalas)",
        province: "Conquest, tyranny",
        symbol: "Upright black hand, thumb and fingers together",
        worshipers: "Conquerors, {@class fighter|PHB|fighters}, {@class monk|PHB|monks}, tyrants",
    )

    ScrollView {
        DeityStats(deity: deity)
            .tint(.statBlock)
            .padding()
    }
}
