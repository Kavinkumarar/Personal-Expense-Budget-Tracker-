

import Foundation
import SwiftData

@Model
final class Transaction {
    var id: UUID
    var title: String
    var amount: Double
    var typeRaw: String
    var categoryRaw: String
    var paymentModeRaw: String
    var date: Date
    var notes: String
    
    var type: TransactionType {
        get { TransactionType(rawValue: typeRaw) ?? .expense }
        set { typeRaw = newValue.rawValue }
    }
    
    var category: Category {
        get { Category(rawValue: categoryRaw) ?? .other }
        set { categoryRaw = newValue.rawValue }
    }
    
    var paymentMode: PaymentMode {
        get { PaymentMode(rawValue: paymentModeRaw) ?? .upi }
        set { paymentModeRaw = newValue.rawValue }
    }
    
    init(
        id: UUID = UUID(),
        title: String,
        amount: Double,
        type: TransactionType,
        category: Category,
        paymentMode: PaymentMode,
        date: Date = Date(),
        notes: String = ""
    ) {
        self.id = id
        self.title = title
        self.amount = amount
        self.typeRaw = type.rawValue
        self.categoryRaw = category.rawValue
        self.paymentModeRaw = paymentMode.rawValue
        self.date = date
        self.notes = notes
    }
}
