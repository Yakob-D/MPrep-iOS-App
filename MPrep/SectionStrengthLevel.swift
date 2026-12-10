//
//  SectionStrengthLevel.swift
//  MPrep
//
//  Created by Yakob Assefa on 12/8/26.
//

import Foundation

enum SectionStrengthLevel {
    case veryStrong, strong, notStrong, noScore
    
    var displayText: String {
        switch self {
        case .veryStrong:
            return "Very Strong"
        case .strong:
            return "Strong"
        case .notStrong:
            return "Not Strong"
        case .noScore:
            return "No score registered"
        }
    }
}
