//
//  ResultView.swift
//  alergic_checklist
//

import SwiftUI

struct ResultView: View {
    let foundAllergens: [String]
    let onScanAgain: () -> Void
    
    var isSafe: Bool {
        foundAllergens.isEmpty
    }
    
    var body: some View {
        VStack(spacing: 24) {
            
            // Icon
            Image(systemName: isSafe ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                .font(.system(size: 80))
                .foregroundColor(isSafe ? .green : .red)
            
            // Title
            Text(isSafe ? "All Clear" : "Warning")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(isSafe ? .green : .red)
            
            // Subtitle
            Text(isSafe ? "No allergens found in this product." : "The following allergens were detected:")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Allergen list (only shows if found)
            if !isSafe {
                VStack(alignment: .leading, spacing: 10) {
                    ForEach(foundAllergens, id: \.self) { allergen in
                        HStack(spacing: 10) {
                            Circle()
                                .fill(Color.red)
                                .frame(width: 8, height: 8)
                            Text(allergen)
                                .font(.body)
                                .foregroundColor(.primary)
                        }
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.red.opacity(0.08))
                .cornerRadius(12)
                .padding(.horizontal)
            }
            
            Spacer()
            
            // Scan again button
            Button(action: onScanAgain) {
                Label("Scan Another Product", systemImage: "camera")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)
            .padding(.bottom)
        }
        .padding(.top, 40)
    }
}
