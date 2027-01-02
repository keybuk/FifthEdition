//
//  Species+Merging.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/24/26.
//

public extension Species {
    /// Returns the species that a character of a subspecies has.
    ///
    /// The subspecies adds its traits and the values of some other properties to those of the species, and its values
    /// for the rest take the place of the species' own. Where and how it was published is that of the subspecies.
    ///
    /// ```swift
    /// let elf = Species(
    ///     name: "Elf",
    ///     source: "PHB",
    ///     abilityScoreIncreases: [AbilityScoreIncrease([.dexterity: 2])],
    ///     ...
    /// )
    /// let high = Subspecies(name: "High", abilityScoreIncreases: [AbilityScoreIncrease([.intelligence: 1])], ...)
    /// let highElf = elf.merging(high)
    /// // highElf.name is "Elf (High)"
    /// // highElf.abilityScoreIncreases is [AbilityScoreIncrease([.dexterity: 2, .intelligence: 1])]
    /// ```
    ///
    /// - Parameter subspecies: Subspecies of this species.
    /// - Returns: The species with the subspecies.
    func merging(_ subspecies: Subspecies) -> Self {
        let keepsAbilityScoreIncreases = subspecies.abilityScoreIncreases.isEmpty
            && !subspecies.replacedProperties.contains(.abilityScoreIncreases)
        return Self(
            name: Subspecies.Identifier(subspecies.name, species: uid, source: subspecies.source).mergedName,
            alias: subspecies.alias,
            source: subspecies.source,
            page: subspecies.page,
            srd: subspecies.srd,
            srd52: subspecies.srd52,
            basicRules: subspecies.basicRules,
            basicRules2024: subspecies.basicRules2024,
            isLegacy: subspecies.isLegacy,
            otherSources: subspecies.otherSources,
            additionalSources: subspecies.additionalSources,
            referenceSources: subspecies.referenceSources,
            reprintedAs: subspecies.reprintedAs,
            edition: subspecies._edition,
            copyOf: subspecies.copyOf?.uid,
            versions: subspecies.versions,
            subspecies: subspecies.identifier,
            types: subspecies.types ?? types,
            // Text that describes a stat of the species would be wrong beside that of the subspecies.
            typeEntry: subspecies.typeEntry ?? (subspecies.types == nil ? typeEntry : nil),
            sizes: subspecies.sizes ?? sizes,
            sizeEntry: subspecies.sizeEntry ?? (subspecies.sizes == nil ? sizeEntry : nil),
            speeds: subspecies.speeds ?? speeds,
            speedEntry: subspecies.speedEntry ?? (subspecies.speeds == nil ? speedEntry : nil),
            abilityScoreIncreases: subspecies.replacedProperties.contains(.abilityScoreIncreases)
                ? subspecies.abilityScoreIncreases
                : abilityScoreIncreases.merging(subspecies.abilityScoreIncreases),
            abilityScoreIncreaseEntry: subspecies.abilityScoreIncreaseEntry
                ?? (keepsAbilityScoreIncreases ? abilityScoreIncreaseEntry : nil),
            senses: senses.merging(subspecies.senses) { _, range in range },
            lineage: subspecies.lineage ?? lineage,
            age: subspecies.age ?? age,
            heightAndWeight: subspecies.replacedProperties.contains(.heightAndWeight)
                ? subspecies.heightAndWeight
                : subspecies.heightAndWeight ?? heightAndWeight,
            entries: entries(merging: subspecies),
            additionalSpells: additionalSpells.replaced(
                by: subspecies.additionalSpells,
                for: .additionalSpells,
                of: subspecies,
            ),
            armorProficiencies: armorProficiencies.replaced(by: subspecies.armorProficiencies),
            conditionImmunities: conditionImmunities.replaced(
                by: subspecies.conditionImmunities,
                for: .conditionImmunities,
                of: subspecies,
            ),
            damageImmunities: damageImmunities.replaced(
                by: subspecies.damageImmunities,
                for: .damageImmunities,
                of: subspecies,
            ),
            damageResistances: damageResistances.replaced(
                by: subspecies.damageResistances,
                for: .damageResistances,
                of: subspecies,
            ),
            damageVulnerabilities: damageVulnerabilities.replaced(
                by: subspecies.damageVulnerabilities,
                for: .damageVulnerabilities,
                of: subspecies,
            ),
            expertise: expertise.replaced(by: subspecies.expertise),
            feats: feats.replaced(by: subspecies.feats),
            languageProficiencies: subspecies.replacedProperties.contains(.languageProficiencies)
                ? subspecies.languageProficiencies
                : languageProficiencies + subspecies.languageProficiencies,
            skillProficiencies: subspecies.replacedProperties.contains(.skillProficiencies)
                ? subspecies.skillProficiencies
                : skillProficiencies.merging(subspecies.skillProficiencies),
            skillToolLanguageProficiencies: skillToolLanguageProficiencies
                .replaced(by: subspecies.skillToolLanguageProficiencies),
            startingEquipment: startingEquipment.replaced(by: subspecies.startingEquipment),
            toolProficiencies: toolProficiencies.replaced(by: subspecies.toolProficiencies),
            traits: subspecies.replacedProperties.contains(.traits) ? subspecies.traits : traits
                .union(subspecies.traits),
            typeTags: typeTags.replaced(by: subspecies.typeTags),
            weaponMasteries: subspecies.weaponMasteries ?? weaponMasteries,
            weaponProficiencies: weaponProficiencies.replaced(by: subspecies.weaponProficiencies),
            soundClip: subspecies.soundClip ?? soundClip,
            hasFluff: subspecies.hasFluff,
            hasFluffImages: subspecies.hasFluffImages,
        )
    }
}

private extension Species {
    /// Returns the traits of the species with those of a subspecies.
    /// - Parameter subspecies: Subspecies to take traits from.
    /// - Returns: The traits, with those of the species that the subspecies replaces in the same place.
    func entries(merging subspecies: Subspecies) -> [Entry] {
        subspecies.entries.reduce(into: entries) { entries, entry in
            if let replacedName = subspecies.replacedTraits[entry.name],
               let index = entries.firstIndex(where: { $0.name.lowercased() == replacedName.lowercased() })
            {
                entries[index] = entry
            } else {
                entries.append(entry)
            }
        }
    }
}

private extension Collection {
    /// Returns the collection, or that of a subspecies when it has one.
    /// - Parameters:
    ///   - other: Collection of the subspecies.
    ///   - property: Property that holds the collection, when the subspecies may take away its values.
    ///   - subspecies: Subspecies that says which of its properties take the place of those of the species.
    /// - Returns: The collection to use.
    func replaced(
        by other: Self,
        for property: Subspecies.ReplaceableProperty? = nil,
        of subspecies: Subspecies? = nil,
    ) -> Self {
        if let property, let subspecies, subspecies.replacedProperties.contains(property) {
            other
        } else {
            if other.isEmpty {
                self
            } else {
                other
            }
        }
    }
}

private extension [AbilityScoreIncrease] {
    /// Returns every combination of an increase from each of two sets of alternatives.
    /// - Parameter other: Increases of the subspecies.
    /// - Returns: The increases, or those of either set when the other has none.
    func merging(_ other: Self) -> Self {
        guard !isEmpty, !other.isEmpty else { return isEmpty ? other : self }

        return flatMap { increase in
            other.map { other in
                AbilityScoreIncrease(
                    increase.abilities.merging(other.abilities) { _, amount in amount },
                    choice: other.choice ?? increase.choice,
                    maximum: other.maximum ?? increase.maximum,
                    isHidden: increase.isHidden && other.isHidden,
                )
            }
        }
    }
}

private extension [Proficiencies<Skill>] {
    /// Returns every combination of proficiencies from each of two sets of alternatives.
    /// - Parameter other: Proficiencies of the subspecies.
    /// - Returns: The proficiencies, or those of either set when the other has none.
    func merging(_ other: Self) -> Self {
        guard !isEmpty, !other.isEmpty else { return isEmpty ? other : self }

        return flatMap { proficiencies in
            other.map { other in
                Proficiencies(
                    proficiencies.values.union(other.values),
                    choices: proficiencies.choices.union(other.choices),
                )
            }
        }
    }
}
