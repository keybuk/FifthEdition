//
//  ObjectStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an object's stats in the format of its edition.
///
/// A ``ObjectStats`` view displays an object's stats with ``ModernObjectStats`` for the modern 5.5e (2024) edition,
/// or with ``LegacyObjectStats`` for the legacy 5e (2014) edition.
///
/// The edition is the one inferred from the object unless another is given, so an app can present every object in
/// the format of one edition:
/// ```swift
/// ObjectStats(object: object, edition: .modern)
/// ```
///
/// ## Styling
/// The object's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// ObjectStats(object: object)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ObjectStats: View {
    /// Object to display.
    private let object: Object

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an object's stats.
    ///
    /// - Parameters:
    ///   - object: Object to display.
    ///   - edition: Edition whose format to display the object in, or `nil` for the edition inferred from the object.
    public init(object: Object, edition: Edition? = nil) {
        self.object = object
        self.edition = edition
    }

    public var body: some View {
        switch edition ?? object.edition {
        case .legacy: LegacyObjectStats(object: object)
        case .modern: ModernObjectStats(object: object)
        }
    }
}

#Preview("Inferred (Modern)") {
    let object = Object(
        name: "Ballista",
        source: "XDMG",
        type: .siegeWeapon,
        size: [.large],
        armorClass: 15,
        hitPoints: .fixed(50),
        damageImmunities: [.damage(.poison), .damage(.psychic)],
    )

    ScrollView {
        ObjectStats(object: object)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Inferred (Legacy)") {
    let object = Object(
        name: "Ballista",
        source: "DMG",
        reprintedAs: ["Ballista|XDMG"],
        type: .siegeWeapon,
        size: [.large],
        armorClass: 15,
        hitPoints: .fixed(50),
        damageImmunities: [.damage(.poison), .damage(.psychic)],
    )

    ScrollView {
        ObjectStats(object: object)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Modern (Forced)") {
    let object = Object(
        name: "Ballista",
        source: "DMG",
        reprintedAs: ["Ballista|XDMG"],
        type: .siegeWeapon,
        size: [.large],
        armorClass: 15,
        hitPoints: .fixed(50),
        damageImmunities: [.damage(.poison), .damage(.psychic)],
    )

    ScrollView {
        ObjectStats(object: object, edition: .modern)
            .tint(.statBlock)
            .padding()
    }
}

#Preview("Legacy (Forced)") {
    let object = Object(
        name: "Ballista",
        source: "XDMG",
        type: .siegeWeapon,
        size: [.large],
        armorClass: 15,
        hitPoints: .fixed(50),
        damageImmunities: [.damage(.poison), .damage(.psychic)],
    )

    ScrollView {
        ObjectStats(object: object, edition: .legacy)
            .tint(.statBlock)
            .padding()
    }
}
