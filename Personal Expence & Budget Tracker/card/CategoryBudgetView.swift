//
//  CategoryBudgetView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI

struct CategoryBudgetRowView: View {
    let summary: CategoryBudgetSummary
    
    var progress: Double {
        guard summary.limit > 0 else { return 0 }
        return min(summary.spent / summary.limit, 1.0)
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: summary.category.iconName)
                    .foregroundStyle(summary.category.color)
                    .frame(width: 24)
                
                Text(summary.category.rawValue)
                    .font(.subheadline.bold())
                
                Spacer()
                
                Text(summary.status.rawValue)
                    .font(.caption2.bold())
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(summary.status.color.opacity(0.15))
                    .foregroundStyle(summary.status.color)
                    .clipShape(Capsule())
            }
            
            ProgressView(value: progress)
                .tint(summary.status.color)
            
            HStack {
                Text("Spent: ₹\(summary.spent, specifier: "%.0f")")
                Spacer()
                Text("Limit: ₹\(summary.limit, specifier: "%.0f")")
            }
            .font(.caption)
            .foregroundStyle(.secondary)
        }
        .padding()
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
    }
}
