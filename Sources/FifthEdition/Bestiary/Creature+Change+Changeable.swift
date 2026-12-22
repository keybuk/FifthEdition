//
//  Creature+Change+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Creature.Change: Changeable {
    /// Returns the value with a change made.
    ///
    /// A change to the text of the changes reaches the items they add and the text changes they hold, so that
    /// variables a copy writes in either are filled. The other changes hold no text, and stay as they are.
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed changes.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var value = self
        value.spellcasting = try spellcasting.applying(each: change)
        value.trait = try trait.applying(each: change)
        value.actionHeader = try actionHeader.applying(each: change)
        value.action = try action.applying(each: change)
        value.bonusHeader = try bonusHeader.applying(each: change)
        value.bonus = try bonus.applying(each: change)
        value.reactionHeader = try reactionHeader.applying(each: change)
        value.reaction = try reaction.applying(each: change)
        value.legendaryHeader = try legendaryHeader.applying(each: change)
        value.legendary = try legendary.applying(each: change)
        value.mythicHeader = try mythicHeader.applying(each: change)
        value.mythic = try mythic.applying(each: change)
        value.variants = try variants.applying(each: change)
        value.entries = try entries.applying(each: change)
        return value
    }
}
