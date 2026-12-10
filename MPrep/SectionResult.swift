//
//  SectionResult.swift
//  MPrep
//
//  Created by Yakob Assefa on 12/5/26.
//

import Foundation

struct SectionResult {
    var section: MCATSection
    var score: Int?
    
    func strengthLabel() -> SectionStrengthLevel {
        if let sectionScore = score{
            if sectionScore >= 125 {
                return .veryStrong
            } else if sectionScore >= 122 {
                return .strong
            } else {
                return .notStrong
            }
        } else {
            return SectionStrengthLevel.noScore
        }
    }
}
