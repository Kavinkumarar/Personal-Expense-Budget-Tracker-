

import Foundation
import SwiftData

@MainActor
final class DataStoreService {
    private let context: ModelContext
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func addTransaction(_ transaction: Transaction) throws {
        context.insert(transaction)
        try context.save()
    }
    
    func updateTransaction() throws {
        try context.save()
    }
    
    func deleteTransaction(_ transaction: Transaction) throws {
        context.delete(transaction)
        try context.save()
    }
}
