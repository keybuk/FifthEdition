//
//  SkillBrowser.swift
//  FifthEditionApp
//
//  Created by Scott James Remnant on 12/23/26.
//

import FifthEdition
import FifthEditionUI
import SwiftUI

/// View displaying a list of skills, with the rules for the skill selected.
struct SkillBrowser: View {
    /// Rules for the skills to list.
    private let groups: [SourceGroup<Skill.Rules>]

    /// Identity of the skill selected.
    @Binding private var selection: UID?

    /// Creates a view of a list of skills.
    /// - Parameters:
    ///   - groups: Rules for the skills to list.
    ///   - selection: Identity of the skill selected.
    init(groups: [SourceGroup<Skill.Rules>], selection: Binding<UID?>) {
        self.groups = groups
        _selection = selection
    }

    var body: some View {
        ContentBrowser(groups: groups, selection: $selection) { rules in
            ContentRow(rules)
        } detail: { rules in
            RulesDetail(RulesEntry(rules))
        }
    }
}

#Preview {
    @Previewable @State var selection: UID?

    SkillBrowser(groups: [
        SourceGroup(contents: [
            Skill.Rules(
                name: "Acrobatics",
                source: "XPHB",
                page: 14,
                ability: .dexterity,
                entries: ["Stay on your feet in a tricky situation, or perform an acrobatic stunt."],
            ),
        ], name: "Player’s Handbook (2024)", source: "XPHB"),
    ], selection: $selection)
        .environment(Library())
        .environment(Navigation())
}
