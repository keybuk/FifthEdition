//
//  FluffProviding+Fluff.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/30/26.
//

public extension FluffProviding {
    /// Returns the lore and images of the content.
    ///
    /// This is the first fluff that one of the ``fluffIdentifiers`` finds, so a version may have that of the content it
    /// is a version of.
    ///
    /// ```swift
    /// let fluff = [FluffIdentifier("Goblin", source: "MM"): Fluff<Creature>(name: "Goblin", source: "MM", ...)]
    /// Creature(name: "Goblin", source: "MM", ..., hasFluff: true).fluff(from: fluff)
    /// // Fluff<Creature>(name: "Goblin", source: "MM", ...)
    /// ```
    ///
    /// - Parameter fluff: Fluff to look in, by the ``Fluff/identifier`` of each.
    /// - Returns: The fluff, or `nil` when there is none.
    func fluff(from fluff: [FluffIdentifier: Fluff<Self>]) -> Fluff<Self>? {
        fluffIdentifiers.lazy.compactMap { fluff[$0] }.first
    }
}
