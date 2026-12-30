//
//  SpellListItem.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

/// Spell on the list that homebrew gives a class or subclass, or another list that its spells are taken from.
///
/// For example, the list of a class that has every spell of a wizard, and one more:
/// ```swift
/// let spellList: Set<SpellListItem> = [.characterClass("Wizard|PHB"), .spell("Cure Wounds|PHB")]
/// ```
public enum SpellListItem: Equatable, Hashable, Sendable {
    /// Every spell on the list of a class.
    case characterClass(UID)

    /// Every spell of a group, such as a homebrew spell list, or only those of some schools when any are given.
    case group(UID, schools: Set<SpellSchool> = [])

    /// Spell.
    case spell(UID)

    /// Every spell on the list of a subclass, which has a full name as well as the short one of its identifier.
    case subclass(Subclass.Identifier, name: String)

    /// Every spell on the list of a further choice within a subclass, such as a kind of land for a druid.
    case subSubclass(UID, subclass: Subclass.Identifier, subclassName: String)
}
