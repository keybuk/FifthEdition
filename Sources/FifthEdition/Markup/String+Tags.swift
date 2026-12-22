//
//  String+Tags.swift
//  FifthEdition
//
//  Created by Scott James Remnant on 12/22/26.
//

extension String {
    /// Returns the ranges of the top-level inline markup tags and variables in the string.
    ///
    /// A tag or variable runs from its opening `{@` or `{=` to the matching closing brace, so a tag may contain other
    /// tags. One that is never closed isn't a tag, and is left as text.
    ///
    /// - Returns: Ranges of the tags and variables, in order.
    func tagRanges() -> [Range<Index>] {
        var ranges: [Range<Index>] = []
        var start = startIndex
        var depth = 0

        var index = startIndex
        while index < endIndex {
            let next = self.index(after: index)
            if self[index] == "{", next < endIndex, self[next] == "@" || self[next] == "=" {
                if depth == 0 {
                    start = index
                }
                depth += 1
            } else if self[index] == "}", depth > 0 {
                depth -= 1
                if depth == 0 {
                    ranges.append(start..<next)
                }
            }
            index = next
        }
        return ranges
    }
}
