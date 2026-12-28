//
//  TrapType+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension TrapType: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(TrapType, String)] = [
        (.complex, "CMPX"),
        (.general, "TRP"),
        (.haunted, "HAUNT"),
        (.magical, "MAG"),
        (.mechanical, "MECH"),
        (.simple, "SMPL"),
    ]
}
