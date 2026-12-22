//
//  Entry+Named.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension Entry: Named {
    /// Name of the value, which a copy can change: the text of a string, the name of an entry object, and empty for an
    /// entry object without one.
    ///
    /// Setting the name of an entry that can't have one leaves it as it is.
    public var name: String {
        get {
            switch self {
            case let .string(string): string
            case let .spellcasting(spellcasting): spellcasting.name
            case let .section(value), let .entries(value), let .inline(value), let .inlineBlock(value),
                 let .inset(value),
                 let .insetReadaloud(value),
                 let .variant(value),
                 let .variantInner(value),
                 let .variantSub(value),
                 let .actions(value): value.name ?? ""
            case let .homebrew(value): value.name ?? ""
            case let .quote(value): value.name ?? ""
            case let .options(value): value.name ?? ""
            case let .tableGroup(value): value.name ?? ""
            case let .table(value): value.name ?? ""
            case let .tableRow(value): value.name ?? ""
            case let .tableCell(value): value.name ?? ""
            case let .list(value): value.name ?? ""
            case let .bonus(value), let .bonusSpeed(value): value.name ?? ""
            case let .dice(value): value.name ?? ""
            case let .abilityDc(value), let .abilityAttackMod(value): value.name ?? ""
            case let .abilityGeneric(value): value.name ?? ""
            case let .link(value): value.name ?? ""
            case let .optFeature(value): value.name ?? ""
            case let .item(value), let .itemSub(value): value.name ?? ""
            case let .itemSpell(value): value.name ?? ""
            case let .image(value): value.name ?? ""
            case let .gallery(value): value.name ?? ""
            case let .attack(value): value.name ?? ""
            case let .statblock(value): value.name ?? ""
            case let .flowchart(value): value.name ?? ""
            case let .flowBlock(value): value.name ?? ""
            case let .ingredient(value): value.name ?? ""
            case let .wrapper(value): value.name ?? ""
            case .integer, .statblockInline, .refClassFeature, .refSubclassFeature, .refOptionalFeature, .refFeat,
                 .hr: ""
            }
        }
        set {
            switch self {
            case .string: self = .string(newValue)
            case var .spellcasting(spellcasting):
                spellcasting.name = newValue
                self = .spellcasting(spellcasting)
            case let .section(value): self = .section(value.named(newValue))
            case let .entries(value): self = .entries(value.named(newValue))
            case let .homebrew(value): self = .homebrew(value.named(newValue))
            case let .quote(value): self = .quote(value.named(newValue))
            case let .inline(value): self = .inline(value.named(newValue))
            case let .inlineBlock(value): self = .inlineBlock(value.named(newValue))
            case let .options(value): self = .options(value.named(newValue))
            case let .tableGroup(value): self = .tableGroup(value.named(newValue))
            case let .table(value): self = .table(value.named(newValue))
            case let .tableRow(value): self = .tableRow(value.named(newValue))
            case let .tableCell(value): self = .tableCell(value.named(newValue))
            case let .list(value): self = .list(value.named(newValue))
            case let .bonus(value): self = .bonus(value.named(newValue))
            case let .bonusSpeed(value): self = .bonusSpeed(value.named(newValue))
            case let .dice(value): self = .dice(value.named(newValue))
            case let .abilityDc(value): self = .abilityDc(value.named(newValue))
            case let .abilityAttackMod(value): self = .abilityAttackMod(value.named(newValue))
            case let .abilityGeneric(value): self = .abilityGeneric(value.named(newValue))
            case let .link(value): self = .link(value.named(newValue))
            case let .optFeature(value): self = .optFeature(value.named(newValue))
            case let .inset(value): self = .inset(value.named(newValue))
            case let .insetReadaloud(value): self = .insetReadaloud(value.named(newValue))
            case let .variant(value): self = .variant(value.named(newValue))
            case let .variantInner(value): self = .variantInner(value.named(newValue))
            case let .variantSub(value): self = .variantSub(value.named(newValue))
            case let .item(value): self = .item(value.named(newValue))
            case let .itemSub(value): self = .itemSub(value.named(newValue))
            case let .itemSpell(value): self = .itemSpell(value.named(newValue))
            case let .image(value): self = .image(value.named(newValue))
            case let .gallery(value): self = .gallery(value.named(newValue))
            case let .actions(value): self = .actions(value.named(newValue))
            case let .attack(value): self = .attack(value.named(newValue))
            case let .statblock(value): self = .statblock(value.named(newValue))
            case let .flowchart(value): self = .flowchart(value.named(newValue))
            case let .flowBlock(value): self = .flowBlock(value.named(newValue))
            case let .ingredient(value): self = .ingredient(value.named(newValue))
            case let .wrapper(value): self = .wrapper(value.named(newValue))
            case .integer, .statblockInline, .refClassFeature, .refSubclassFeature, .refOptionalFeature, .refFeat,
                 .hr: break
            }
        }
    }
}

private extension Entry.Common {
    /// Returns the entry object with a name.
    /// - Parameter name: Name to give the entry object.
    /// - Returns: The entry object named `name`.
    func named(_ name: String) -> Self {
        var value = self
        value.name = name
        return value
    }
}
