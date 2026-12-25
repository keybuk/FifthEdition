//
//  VehicleStationSection.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying a station of a vehicle, with its Armor Class, hit points, and cost.
struct VehicleStationSection: View {
    /// Locale to format text in.
    @Environment(\.locale) private var locale

    /// Style to display inline markup in.
    @Environment(\.markupStyle) private var markupStyle

    /// Edition whose format to display the station in.
    private let edition: Edition

    /// Station to display.
    private let station: Vehicle.Station

    /// Title of the section.
    private let title: LocalizedStringKey

    /// Creates a view displaying a station of a vehicle.
    /// - Parameters:
    ///   - title: Title of the section.
    ///   - station: Station to display.
    ///   - edition: Edition whose format to display the station in.
    init(_ title: LocalizedStringKey, station: Vehicle.Station, edition: Edition) {
        self.title = title
        self.station = station
        self.edition = edition
    }

    var body: some View {
        VehicleSection(title) {
            if !station.sizes.sizes.isEmpty {
                subtitle
                    .foregroundStyle(edition == .legacy ? Color.primary : Color.secondary)
                    .italic()
            }

            if let armorClass = station.armorClass {
                Stat("Armor Class:", "\(armorClass)")
            } else {
                Stat("Armor Class:", "—")
            }

            if let hitPoints = station.hitPoints {
                Stat("Hit Points:", "\(hitPoints)")
            } else {
                Stat("Hit Points:", "—")
            }

            if !station.costs.isEmpty {
                let cost: Item.Cost.FormatStyle = .itemCost(case: edition == .legacy ? .lowercased : .uppercased)
                Stat(
                    "Cost:",
                    "\(station.costs, format: .vehicleStationCosts(memberStyle: .vehicleStationCost(cost: cost)), style: markupStyle, locale: locale)",
                )
            }

            EntryView(station.entries + station.actions.map { .entries(.init(name: $0.name, entries: $0.entries)) })
                .entryDepth(.inline)
                .padding(.top, 4)
        }
    }

    /// Size of the station, which is an object.
    private var subtitle: Text {
        switch edition {
        case .legacy: Text("\(station.sizes, style: markupStyle, locale: locale) object", bundle: .module)
        case .modern: Text("\(station.sizes, style: markupStyle, locale: locale) Object", bundle: .module)
        }
    }
}

#Preview {
    let station = Vehicle.Station(
        name: "Ballista",
        armorClass: 15,
        hitPoints: 50,
        costs: [.init(.copper(5000), note: "ballista"), .init(.copper(500), note: "bolt")],
        entries: ["It takes 1 action to load the ballista."],
        actions: [.init("Bolt", entries: ["{@atk rw} {@hit 6} to hit. {@h}16 ({@damage 3d10}) piercing damage."])],
    )

    ScrollView {
        VStack(alignment: .leading) {
            VehicleStationSection("\(station.name)", station: station, edition: .modern)
        }
        .tint(.statBlock)
        .padding()
    }
}
