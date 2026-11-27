
import Foundation

enum PaymentMode: String, Codable, CaseIterable, Identifiable {
    case upi = "UPI"
    case cash = "Cash"
    case creditCard = "Credit Card"
    case debitCard = "Debit Card"
    case netBanking = "Net Banking"
    
    var id: String { rawValue }
}
