//
//  LegendaryGroup+Change.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

import MemberwiseInit

public extension LegendaryGroup {
    /// Changes that a template makes to a legendary group.
    ///
    /// Each property holds the changes to the legendary group property of the same name, made in order.
    @MemberwiseInit(.public)
    struct Change: Equatable, Hashable, Sendable {
        /// Changes to the lair actions.
        public var lairActions: [ListChange<Entry>] = []

        /// Changes to the regional effects.
        public var regionalEffects: [ListChange<Entry>] = []

        /// Changes to the mythic encounter.
        public var mythicEncounter: [ListChange<Entry>] = []
    }
}

extension LegendaryGroup: Changeable {
    /// Returns the value with changes made.
    /// - Parameter change: Changes to make.
    /// - Returns: The changed legendary group.
    /// - Throws: ``CopyError`` when a change can't be made.
    public func applying(_ change: Change) throws(CopyError) -> Self {
        var legendaryGroup = self
        for change in change.lairActions {
            try legendaryGroup.lairActions.apply(change)
        }
        for change in change.regionalEffects {
            try legendaryGroup.regionalEffects.apply(change)
        }
        for change in change.mythicEncounter {
            try legendaryGroup.mythicEncounter.apply(change)
        }
        return legendaryGroup
    }
}
