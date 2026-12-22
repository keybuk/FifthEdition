//
//  String+Named.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension String: Named {
    /// Name of the value, which a copy can change: the string itself.
    public var name: String {
        get { self }
        set { self = newValue }
    }
}
