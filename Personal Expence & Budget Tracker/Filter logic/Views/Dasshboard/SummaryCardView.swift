//
//  SummaryCardView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI

struct SummaryCardView: View {
    let totalBudget: Double
    let totalSpent: Double
    let remaining: Double
    var onEditBudget: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Monthly Budget Overview")
                    .font(.headline)
                    .foregroundStyle(.white.opacity(0.9))
                Spacer()
                Button(action: onEditBudget) {
                    Image(systemName: "pencil.circle.fill")
                        .font(.title3)
                        .foregroundStyle(.white)
                }
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("Remaining Balance")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.8))
                Text("₹\(remaining, specifier: "%.2f")")
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(remaining < 0 ? .yellow : .white)
            }
            
            Divider().background(.white.opacity(0.4))
            
            HStack {
                VStack(alignment: .leading) {
                    Text("Total Budget")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                    Text("₹\(totalBudget, specifier: "%.0f")")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                }
                Spacer()
                VStack(alignment: .trailing) {
                    Text("Total Spent")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.8))
                    Text("₹\(totalSpent, specifier: "%.0f")")
                        .font(.subheadline.bold())
                        .foregroundStyle(.white)
                }
            }
        }
        .padding()
        .background(
            LinearGradient(colors: [.blue, .indigo], startPoint: .topLeading, endPoint: .bottomTrailing)
        )
        .cornerRadius(16)
        .shadow(radius: 4)
    }
}
