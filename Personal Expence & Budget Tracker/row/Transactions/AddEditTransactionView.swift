//
//  AddEditTransactionView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI
import SwiftData

struct AddEditTransactionView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    var transactionToEdit: Transaction?
    @StateObject private var viewModel = TransactionViewModel()
    
    @State private var title: String = ""
    @State private var amountText: String = ""
    @State private var type: TransactionType = .expense
    @State private var category: Category = .food
    @State private var paymentMode: PaymentMode = .upi
    @State private var date: Date = Date()
    @State private var notes: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Transaction Type") {
                    Picker("Type", selection: $type) {
                        ForEach(TransactionType.allCases) { item in
                            Text(item.rawValue).tag(item)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                
                Section("Details") {
                    TextField("Title (e.g., Lunch, Metro Ticket)", text: $title)
                    
                    TextField("Amount (₹)", text: $amountText)
                        .keyboardType(.decimalPad)
                    
                    Picker("Category", selection: $category) {
                        ForEach(Category.allCases) { cat in
                            Label(cat.rawValue, systemImage: cat.iconName).tag(cat)
                        }
                    }
                    
                    Picker("Payment Mode", selection: $paymentMode) {
                        ForEach(PaymentMode.allCases) { mode in
                            Text(mode.rawValue).tag(mode)
                        }
                    }
                    
                    DatePicker("Date", selection: $date, displayedComponents: [.date, .hourAndMinute])
                }
                
                Section("Notes") {
                    TextField("Optional notes...", text: $notes, axis: .vertical)
                        .lineLimit(3...5)
                }
            }
            .navigationTitle(transactionToEdit == nil ? "Add Transaction" : "Edit Transaction")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Save") {
                        let success = viewModel.saveTransaction(
                            existing: transactionToEdit,
                            title: title,
                            amountText: amountText,
                            type: type,
                            category: category,
                            paymentMode: paymentMode,
                            date: date,
                            notes: notes,
                            context: modelContext
                        )
                        if success { dismiss() }
                    }
                    .bold()
                }
            }
            .onAppear {
                if let tx = transactionToEdit {
                    title = tx.title
                    amountText = String(format: "%.2f", tx.amount)
                    type = tx.type
                    category = tx.category
                    paymentMode = tx.paymentMode
                    date = tx.date
                    notes = tx.notes
                }
            }
            .alert("Validation Error", isPresented: Binding(
                get: { viewModel.alertMessage != nil },
                set: { if !$0 { viewModel.alertMessage = nil } }
            )) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(viewModel.alertMessage ?? "")
            }
        }
    }
}
