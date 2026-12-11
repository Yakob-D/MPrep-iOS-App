//
//  ContentView.swift
//  MPrep
//
//  Created by Yakob Assefa on 11/30/26.
//

import SwiftUI

struct ContentView: View {
    let appName = "MPrep"
    let sections = MCATSection.allCases
    let sectionScores: [MCATSection: Int] = [.chemPhys: 128, .cars: 120, .bioBiochem: 125, .psychSoc: 119]
    
//    Helper function that validates score to be within the valid range of 118 - 132. Throws custom ScoreError if not.
    func validateScore(score: Int) throws -> Int {
        guard score >= 118 else { throw ScoreError.scoreBelowMin }
        guard score <= 132 else { throw ScoreError.scoreAboveMax }
        
        return score
    }
    
//    Helper function, generates section results array which holds section result instances having section name and score.
    func generateSectionResults() -> [SectionResult] {
        var sectionResults: [SectionResult] = []
        for section in sections {
            if let sectionScore = sectionScores[section] {
                let sectionResult = SectionResult(section: section, score: sectionScore)
                sectionResults.append(sectionResult)
            } else {
                let sectionResult = SectionResult(section: section)
                sectionResults.append(sectionResult)
            }
        }
        return sectionResults
    }
    
//    Helper function, calculates average score taking in the section results array.
    func averageScore(of results: [SectionResult]) -> Double {
        let scores = results.compactMap { $0.score }
        
        if scores.isEmpty {
            return 0
        }
        
        let total: Double = scores.reduce(0) { $0 + Double($1) }
        
        let average: Double = total / Double(scores.count)
        
        return average
    }
    
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text(appName)
            
            let sectionResults = generateSectionResults()
                        
//            Loop through the section results and display the section name, label, score, strength, and average score.
            ForEach(sectionResults, id: \.section){ item in
                Text(item.section.rawValue)
                if let sectionScore = item.score{
                    Text("\(item.section.rawValue) score: \(sectionScore)")
                } else{
                    Text("No score registered for \(item.section.rawValue)")
                }
                let strength = item.strengthLabel()
                Text("Strength: \(strength.displayText)")
            }
            
            let average = averageScore(of: sectionResults)
            Text("Average score: \(average)")
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
