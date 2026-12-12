//
//  SectionRow.swift
//  MPrep
//
//  Created by Yakob Assefa on 12/11/26.
//

import SwiftUI

struct SectionRow: View {
    let sectionResult: SectionResult
    var body: some View {
        VStack {
            Text(sectionResult.section.rawValue)
                .font(.headline)
            if let score = sectionResult.score {
                Text("Section Score: \(score)")
            } else {
                Text("No score registered.")
            }
            let strength = sectionResult.strengthLabel()
            Text("Strength: \(strength.displayText)")
        }
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    SectionRow(sectionResult: SectionResult(section: .cars, score: 119))
}

#Preview("Dark, largest text") {
    SectionRow(sectionResult: SectionResult(section: .chemPhys, score: 119))
        .preferredColorScheme(.dark)
        .dynamicTypeSize(.accessibility5)
}

#Preview("No score test") {
    SectionRow(sectionResult: SectionResult(section: .bioBiochem))
}
