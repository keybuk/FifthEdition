//
//  SubclassFeature+Identifier+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension SubclassFeature.Identifier: Named {}

extension SubclassFeature.Identifier: Changeable {
    /// Returns the value with a change made to its string format.
    ///
    /// ```swift
    /// let identifier: SubclassFeature.Identifier = "Frenzy|Barbarian|XPHB|Berserker|XPHB|3"
    /// try identifier.applying(.replace(Replacement("Barbarian", replacement: "Marauder")))
    /// // "Frenzy|Marauder|XPHB|Berserker|XPHB|3"
    /// ```
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed identifier.
    /// - Throws: ``CopyError/invalidIdentifier(_:)`` when the changed string is not in the format of an identifier, and
    ///   any other ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        let string = try string.applying(change)
        guard let identifier = Self(string: string) else { throw .invalidIdentifier(string) }
        return identifier
    }
}

extension SubclassFeature.Identifier: TextChangeable {}
