

import Foundation
import SwiftData
import Foundation
import SwiftData
import Combine

@MainActor
final class TransactionViewModel: ObservableObject {
    @Published var searchText: String = ""
    @Published var selectedCategory: Category? = nil
    @Published var selectedType: TransactionType? = nil
    @Published var alertMessage: String?
    
    func filteredTransactions(_ transactions: [Transaction]) -> [Transaction] {
        transactions.filter { item in
            let matchesSearch = searchText.isEmpty ||
                item.title.localizedCaseInsensitiveContains(searchText)
            let matchesCategory = selectedCategory == nil ||
                item.category == selectedCategory
            let matchesType = selectedType == nil ||
                item.type == selectedType
            
            return matchesSearch && matchesCategory && matchesType
        }
        .sorted { $0.date > $1.date }
    }
    
    func saveTransaction(
        existing: Transaction?,
        title: String,
        amountText: String,
        type: TransactionType,
        category: Category,
        paymentMode: PaymentMode,
        date: Date,
        notes: String,
        context: ModelContext
    ) -> Bool {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !cleanTitle.isEmpty else {
            alertMessage = "Transaction title cannot be empty."
            return false
        }
        guard let amount = Double(amountText), amount > 0 else {
            alertMessage = "Please enter a valid positive amount."
            return false
        }
        
        let store = DataStoreService(context: context)
        do {
            if let existing = existing {
                existing.title = cleanTitle
                existing.amount = amount
                existing.type = type
                existing.category = category
                existing.paymentMode = paymentMode
                existing.date = date
                existing.notes = notes
                try store.updateTransaction()
            } else {
                let newTx = Transaction(
                    title: cleanTitle,
                    amount: amount,
                    type: type,
                    category: category,
                    paymentMode: paymentMode,
                    date: date,
                    notes: notes
                )
                try store.addTransaction(newTx)
            }
            return true
        } catch {
            alertMessage = "Failed to save transaction: \(error.localizedDescription)"
            return false
        }
    }
    
    func deleteTransaction(_ transaction: Transaction, context: ModelContext) {
        let store = DataStoreService(context: context)
        do {
            try store.deleteTransaction(transaction)
        } catch {
            alertMessage = "Failed to delete transaction: \(error.localizedDescription)"
        }
    }
}
