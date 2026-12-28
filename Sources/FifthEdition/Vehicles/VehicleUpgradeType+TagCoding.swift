//
//  VehicleUpgradeType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension VehicleUpgradeType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(VehicleUpgradeType, String)] = [
        (.shipFigurehead, "SHP:F"),
        (.shipHull, "SHP:H"),
        (.shipMiscellaneous, "SHP:O"),
        (.shipMovement, "SHP:M"),
        (.shipWeapon, "SHP:W"),
        (.warMachineArmor, "IWM:A"),
        (.warMachineGadget, "IWM:G"),
        (.warMachineWeapon, "IWM:W"),
    ]
}
