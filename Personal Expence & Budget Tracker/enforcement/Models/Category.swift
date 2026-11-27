
import Foundation
import SwiftUI

enum TransactionType: String, Codable, CaseIterable, Identifiable {
    case expense = "Expense"
    case income = "Income"
    
    var id: String { rawValue }
}

enum Category: String, Codable, CaseIterable, Identifiable {
    case food = "Food"
    case transport = "Transport"
    case bills = "Bills"
    case shopping = "Shopping"
    case salary = "Salary"
    case other = "Other"
    
    var id: String { rawValue }
    
    var iconName: String {
        switch self {
        case .food: return "fork.knife"
        case .transport: return "car.fill"
        case .bills: return "doc.text.fill"
        case .shopping: return "bag.fill"
        case .salary: return "indianrupeesign.circle.fill"
        case .other: return "square.grid.2x2.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .food: return .orange
        case .transport: return .blue
        case .bills: return .red
        case .shopping: return .purple
        case .salary: return .green
        case .other: return .gray
        }
    }
    
    var defaultMonthlyLimit: Double {
        switch self {
        case .food: return 8000
        case .transport: return 4000
        case .bills: return 10000
        case .shopping: return 6000
        case .other: return 3000
        case .salary: return 0
        }
    }
}
