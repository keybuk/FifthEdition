//
//  Table+Parent.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 1/2/27.
//

public extension Table {
    /// Content whose text has a table.
    enum Parent: Equatable, Hashable, Sendable {
        /// Content of any kind but a subclass.
        ///
        /// - Parameters:
        ///   - entity: Kind of the content.
        ///   - uid: Identifier of the content.
        case content(_ entity: Entity, _ uid: UID)

        /// Subclass, which needs its class to identify it.
        ///
        /// - Parameter identifier: Identifier of the subclass.
        case subclass(_ identifier: Subclass.Identifier)
    }
}
