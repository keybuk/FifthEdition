//
//  TextChange+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension TextChange: Changeable {
    /// Returns the value with a change made.
    ///
    /// A change to a replacement changes the text it puts in place of each match, so that variables a copy writes
    /// there are filled like those in the items it adds.
    ///
    /// - Parameter change: Change to make.
    /// - Returns: The changed description.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        switch self {
        case .addToDC, .addToHit, .replaceVariables:
            self
        case let .replace(replacement, fields):
            try .replace(Replacement(replacement.pattern,
                                     replacement: replacement.replacement.applying(change.nested),
                                     isTagInsensitive: replacement.isTagInsensitive),
                         in: fields)
        }
    }
}

extension TextChange: TextChangeRepresentable {
    /// Creates a description of a change to text.
    /// - Parameter textChange: Change to the text of the value.
    public init(_ textChange: TextChange) {
        self = textChange
    }
}
