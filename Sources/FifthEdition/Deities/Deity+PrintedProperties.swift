//
//  Deity+PrintedProperties.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/25/26.
//

public extension Deity {
    /// Property of a deity that is printed on a line of its own, under a label.
    enum PrintedProperty: Equatable, Hashable, Sendable {
        /// Alignment of the deity.
        case alignment(Creature.Alignments)

        /// Other names that worshipers use, which may contain markup.
        case alternateNames([String])

        /// Group within the pantheon, which may contain markup.
        case category(String)

        /// Property from homebrew, under a name of its own.
        case custom(name: String, value: CustomProperty)

        /// What the deity asks of its worshipers, which may contain markup.
        case dogma(String)

        /// Domains that clerics of the deity choose from.
        case domains(Set<Domain>)

        /// Weapons that the deity prefers, which may contain markup.
        case favoredWeapons(String)

        /// Pantheon that the deity belongs to.
        case pantheon(Pantheon)

        /// Plane that the deity lives on, which may contain markup.
        case plane(String)

        /// What the deity has power over, which may contain markup.
        case province(String)

        /// Description of the symbol of the deity, which may contain markup.
        case symbol(String)

        /// Who usually worships the deity, which may contain markup.
        case worshipers(String)
    }
}

public extension Deity {
    /// Properties of the deity to print beneath its name, in the alphabetical order of their English labels.
    ///
    /// Properties that the deity doesn't have are left out, as are those from homebrew that are blank.
    ///
    /// ```swift
    /// let deity = Deity(
    ///     name: "Tyr",
    ///     source: "PHB",
    ///     customProperties: ["Favored Animal": "Wolf"],
    ///     domains: [.war],
    ///     pantheon: .norse,
    /// )
    /// deity.printedProperties
    /// // [.domains([.war]), .custom(name: "Favored Animal", value: "Wolf"), .pantheon(.norse)]
    /// ```
    var printedProperties: [PrintedProperty] {
        let properties: [PrintedProperty?] = [
            alignment.map(PrintedProperty.alignment),
            !alternateNames.isEmpty ? .alternateNames(alternateNames) : nil,
            category.map(PrintedProperty.category),
            dogma.map(PrintedProperty.dogma),
            !domains.isEmpty ? .domains(domains) : nil,
            favoredWeapons.map(PrintedProperty.favoredWeapons),
            plane.map(PrintedProperty.plane),
            .pantheon(pantheon),
            province.map(PrintedProperty.province),
            symbol.map(PrintedProperty.symbol),
            worshipers.map(PrintedProperty.worshipers),
        ]
        let customProperties = customProperties
            .filter { !$0.value.isBlank }
            .map { PrintedProperty.custom(name: $0.key, value: $0.value) }

        // Case is not significant, so that homebrew names sort among the labels. Lowercasing of English labels not
        // localized.
        return (properties.compactMap(\.self) + customProperties)
            .sorted { $0.label.lowercased() < $1.label.lowercased() }
    }
}

private extension Deity.PrintedProperty {
    /// Label that the property is printed under in English, which gives its place among the others.
    var label: String {
        switch self {
        case .alignment: "Alignment"
        case .alternateNames: "Alternate Names"
        case .category: "Category"
        case let .custom(name, _): name
        case .dogma: "Dogma"
        case .domains: "Domains"
        case .favoredWeapons: "Favored Weapons"
        case .pantheon: "Pantheon"
        case .plane: "Home Plane"
        case .province: "Province"
        case .symbol: "Symbol"
        case .worshipers: "Typical Worshipers"
        }
    }
}

private extension CustomProperty {
    /// Whether the value is text with nothing in it.
    var isBlank: Bool {
        if case let .string(string) = self { string.allSatisfy(\.isWhitespace) } else { false }
    }
}
