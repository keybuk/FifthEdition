//
//  ModernObjectStats.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a modern object's stats.
///
/// A ``ModernObjectStats`` view displays the size, Armor Class, hit points, speed, ability scores, immunities, and
/// senses of a modern object, in the format used in the 2024 5.5e edition books.
///
/// ## Styling
/// The object's name and the title of each stat use the active ``tint(_:)`` color. The `statBlock` color can be used
/// to apply the standard coloring to these elements while still using the primary UI color for the values for higher
/// contrast on a display:
/// ```swift
/// ModernObjectStats(object: object)
///     .tint(.statBlock)
/// ```
///
/// Inline markup is displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ModernObjectStats: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Object to display.
    private let object: Object

    /// Creates a view of an object's stats.
    ///
    /// - Parameter object: Object to display.
    public init(object: Object) {
        self.object = object
    }

    public var body: some View {
        VStack(alignment: .leading) {
            Text("\(object.name)", bundle: .module)
                .font(.title.lowercaseSmallCaps())
                .fontWeight(.bold)
                .foregroundStyle(.tint)

            subtitle
                .foregroundStyle(Color.secondary)
                .italic()

            if let armorClass = object.armorClass {
                Stat("Armor Class:", "\(armorClass, style: markupStyle, locale: locale)")
            }

            if let hitPoints = object.hitPoints {
                Stat("Hit Points:", "\(hitPoints, style: markupStyle, locale: locale)")
            }

            if let speeds = object.speeds {
                Stat("Speed:", "\(speeds, style: markupStyle, locale: locale)")
            }

            if !object.abilities.isEmpty {
                ModernAbilities(object: object)
            }

            if !object.damageVulnerabilities.isEmpty {
                Stat("Damage Vulnerabilities:", "\(object.damageVulnerabilities, style: markupStyle, locale: locale)")
            }

            if !object.damageResistances.isEmpty {
                Stat("Damage Resistances:", "\(object.damageResistances, style: markupStyle, locale: locale)")
            }

            if !object.damageImmunities.isEmpty {
                Stat("Damage Immunities:", "\(object.damageImmunities, style: markupStyle, locale: locale)")
            }

            if !object.conditionImmunities.isEmpty {
                Stat("Condition Immunities:", "\(object.conditionImmunities, style: markupStyle, locale: locale)")
            }

            if !object.senses.isEmpty {
                Stat("Senses:", "\(object.senses, style: markupStyle, locale: locale)")
            }
        }
        .idealHeight()
    }

    /// Size of the object, and its type when it is a creature as well.
    private var subtitle: Text {
        if object.type == .generic {
            Text("Variable Size Object", bundle: .module)
        } else if let creatureType = object.creatureType {
            Text(
                "\(object.size, style: markupStyle, locale: locale) \(creatureType, style: markupStyle, locale: locale)",
                bundle: .module,
            )
        } else {
            Text("\(object.size, style: markupStyle, locale: locale) Object", bundle: .module)
        }
    }
}

#Preview {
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
        ModernObjectStats(object: object)
            .tint(.statBlock)
            .padding()
    }
}
