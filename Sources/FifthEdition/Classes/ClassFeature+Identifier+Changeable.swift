//
//  ClassFeature+Identifier+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/29/26.
//

extension ClassFeature.Identifier: Named {}

extension ClassFeature.Identifier: Changeable {
    /// Returns the value with a change made to its string format.
    ///
    /// ```swift
    /// let identifier: ClassFeature.Identifier = "Rage|Barbarian|XPHB|1"
    /// try identifier.applying(.replace(Replacement("Barbarian", replacement: "Marauder")))
    /// // "Rage|Marauder|XPHB|1"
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

extension ClassFeature.Identifier: TextChangeable {}
