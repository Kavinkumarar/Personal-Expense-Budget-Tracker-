
import Foundation
import SwiftUI
import Foundation
import SwiftUI
import Combine

@MainActor
final class DashboardViewModel: ObservableObject {
    @AppStorage("totalMonthlyBudget") var totalMonthlyBudget: Double = 30000.0
    
    func currentMonthTransactions(from allTransactions: [Transaction]) -> [Transaction] {
        let calendar = Calendar.current
        let now = Date()
        return allTransactions.filter {
            calendar.isDate($0.date, equalTo: now, toGranularity: .month)
        }
    }
    
    func totalSpent(from transactions: [Transaction]) -> Double {
        currentMonthTransactions(from: transactions)
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }
    
    func totalIncome(from transactions: [Transaction]) -> Double {
        currentMonthTransactions(from: transactions)
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }
    
    func remainingBalance(from transactions: [Transaction]) -> Double {
        let spent = totalSpent(from: transactions)
        return totalMonthlyBudget - spent
    }
    
    func categorySummaries(from transactions: [Transaction]) -> [CategoryBudgetSummary] {
        let monthlyExpenses = currentMonthTransactions(from: transactions).filter { $0.type == .expense }
        let expenseCategories: [Category] = [.food, .transport, .bills, .shopping, .other]
        
        return expenseCategories.map { category in
            let spent = monthlyExpenses
                .filter { $0.category == category }
                .reduce(0) { $0 + $1.amount }
            return CategoryBudgetSummary(
                category: category,
                spent: spent,
                limit: category.defaultMonthlyLimit
            )
        }
    }
}
