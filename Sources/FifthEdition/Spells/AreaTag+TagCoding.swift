//
//  AreaTag+TagCoding.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/28/26.
//

extension AreaTag: TagCoding {
    /// Maps each value to its tag.
    public static let tags: [(AreaTag, String)] = [
        (.singleTarget, "ST"),
        (.multipleTargets, "MT"),
        (.circle, "R"),
        (.cone, "N"),
        (.cube, "C"),
        (.cylinder, "Y"),
        (.hemisphere, "H"),
        (.emanation, "E"),
        (.line, "L"),
        (.sphere, "S"),
        (.square, "Q"),
        (.wall, "W"),
    ]
}
