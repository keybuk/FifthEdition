//
//  ObjectEntries.swift
//  FifthEditionUI
//
//  Created by Scott James Remnant on 12/24/26.
//

import FifthEdition
import SwiftUI

/// View displaying an object's description.
///
/// A ``ObjectEntries`` view displays an object's description, followed by the actions that can be taken with it.
///
/// Together with ``ObjectStats`` it makes a complete object:
/// ```swift
/// VStack(alignment: .leading) {
///     ObjectStats(object: object)
///     ObjectEntries(object: object)
/// }
/// .tint(.statBlock)
/// ```
///
/// The books of both editions display an object's description in the same format, so the edition is accepted for
/// consistency with ``ObjectStats`` and ignored.
///
/// ## Styling
/// Headings follow the styling of ``EntryView``: they use the active ``tint(_:)`` color, and inline markup is
/// displayed in the style set by ``SwiftUICore/View/markupStyle(_:)``.
public struct ObjectEntries: View {
    /// Object to display.
    private let object: Object

    /// Edition to display in, or `nil` to infer it.
    private let edition: Edition?

    /// Creates a view of an object's description.
    ///
    /// - Parameters:
    ///   - object: Object to display.
    ///   - edition: Edition whose format to display the object in, or `nil` for the edition
    ///     inferred from the object; ignored, since both editions use the same format.
    public init(object: Object, edition: Edition? = nil) {
        self.object = object
        self.edition = edition
    }

    public var body: some View {
        EntryView(object.entries + object.actionEntries)
            .entryDepth(.inline)
            .padding(.top, 8)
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
        entries: ["A ballista is a massive crossbow that fires heavy bolts."],
        actionEntries: [
            .actions(.init(name: "Bolt", entries: [
                .attack(.init(
                    attackType: .ranged,
                    attackEntries: ["{@hit 6} to hit, range 120/480 ft., one target."],
                    hitEntries: ["16 ({@damage 3d10}) piercing damage."],
                )),
            ])),
        ],
    )

    ScrollView {
        VStack(alignment: .leading) {
            ObjectStats(object: object)
            ObjectEntries(object: object)
        }
        .tint(.statBlock)
        .padding()
    }
}
