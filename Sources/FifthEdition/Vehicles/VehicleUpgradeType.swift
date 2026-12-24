//
//  VehicleUpgradeType.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

/// What an upgrade to a vehicle is for.
///
/// The raw value is how the books write it.
public enum VehicleUpgradeType: String, CaseIterable, Sendable {
    /// Figurehead for the prow of a ship.
    case shipFigurehead = "Ship Upgrade, Figurehead"

    /// Material for the hull of a ship.
    case shipHull = "Ship Upgrade, Hull"

    /// Upgrade for a ship of no particular type.
    case shipMiscellaneous = "Ship Upgrade, Miscellaneous"

    /// Upgrade for what moves a ship, such as its sails.
    case shipMovement = "Ship Upgrade, Movement"

    /// Upgrade for the weapons of a ship.
    case shipWeapon = "Ship Upgrade, Weapon"

    /// Armor for an infernal war machine.
    case warMachineArmor = "Infernal War Machine Upgrade, Armor"

    /// Gadget for an infernal war machine.
    case warMachineGadget = "Infernal War Machine Upgrade, Gadget"

    /// Weapon that an infernal war machine has in place of another.
    case warMachineWeapon = "Infernal War Machine Variant, Weapon"
}

extension VehicleUpgradeType: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}
