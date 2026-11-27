

import SwiftUI

enum BudgetStatus: String {
    case withinLimit = "Within Limit"
    case nearLimit = "Near Limit"
    case exceeded = "Exceeded"
    
    var color: Color {
        switch self {
        case .withinLimit: return .green
        case .nearLimit: return .orange
        case .exceeded: return .red
        }
    }
    
    static func evaluate(spent: Double, limit: Double) -> BudgetStatus {
        guard limit > 0 else { return .withinLimit }
        let ratio = spent / limit
        if ratio > 1.0 {
            return .exceeded
        } else if ratio >= 0.8 {
            return .nearLimit
        } else {
            return .withinLimit
        }
    }
}

struct CategoryBudgetSummary: Identifiable {
    let id = UUID()
    let category: Category
    let spent: Double
    let limit: Double
    var status: BudgetStatus {
        BudgetStatus.evaluate(spent: spent, limit: limit)
    }
}
