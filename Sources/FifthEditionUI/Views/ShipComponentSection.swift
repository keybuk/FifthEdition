//
//  ShipComponentSection.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a component of a ship, with its Armor Class and hit points.
struct ShipComponentSection: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Component to display.
    private let component: Vehicle.Ship.Component

    /// Title of the section.
    private let title: LocalizedStringKey

    /// Creates a view displaying a component of a ship.
    /// - Parameters:
    ///   - title: Title of the section.
    ///   - component: Component to display.
    init(_ title: LocalizedStringKey, component: Vehicle.Ship.Component) {
        self.title = title
        self.component = component
    }

    var body: some View {
        VehicleSection(title) {
            if let armorClass = component.armorClass {
                Stat("Armor Class:", "\(armorClass)")
            }

            if let hitPoints = component.hitPoints {
                let format: Vehicle.HitPoints.FormatStyle = .vehicleHitPoints(
                    quantity: component.count == nil ? .one : .each,
                )
                Stat("Hit Points:", "\(hitPoints, format: format, style: markupStyle, locale: locale)")
            }

            EntryView(component.printedEntries(locale: locale))
                .padding(.top, 4)
        }
    }
}

#Preview {
    let component = Vehicle.Ship.Component(
        name: "Ballistas",
        count: 2,
        armorClass: 15,
        hitPoints: .init(50),
        entries: ["{@atk rw} {@hit 6} to hit, range 120/480 ft., one target."],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ShipComponentSection("\(component.name)", component: component)
        }
        .tint(.statBlock)
        .padding()
    }
}
