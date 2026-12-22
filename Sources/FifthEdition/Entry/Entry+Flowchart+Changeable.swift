//
//  Entry+Flowchart+Changeable.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/21/26.
//

extension Entry.Flowchart: Changeable {
    /// Returns the value with a change made.
    /// - Parameter change: Change to make.
    /// - Returns: The changed value.
    /// - Throws: ``CopyError`` when the change can't be made.
    public func applying(_ change: TextChange) throws(CopyError) -> Self {
        var flowchart = try applyingToName(change)
        if change.reaches(.entries) {
            flowchart.blocks = try blocks.applying(each: change.nested)
        }
        return flowchart
    }
}
