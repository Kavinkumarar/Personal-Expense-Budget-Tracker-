//
//  TransactionDetailView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI
import SwiftData

struct TransactionDetailView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    let transaction: Transaction
    @StateObject private var viewModel = TransactionViewModel()
    
    @State private var showingEditSheet = false
    @State private var showingDeleteConfirmation = false
    
    var body: some View {
        List {
            Section {
                VStack(spacing: 8) {
                    Image(systemName: transaction.category.iconName)
                        .font(.system(size: 40))
                        .foregroundStyle(transaction.category.color)
                    
                    Text(transaction.title)
                        .font(.title2.bold())
                    
                    Text("\(transaction.type == .expense ? "-" : "+")₹\(transaction.amount, specifier: "%.2f")")
                        .font(.largeTitle.bold())
                        .foregroundStyle(transaction.type == .expense ? .red : .green)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical)
            }
            
            Section("Transaction Info") {
                LabeledContent("Type", value: transaction.type.rawValue)
                LabeledContent("Category", value: transaction.category.rawValue)
                LabeledContent("Payment Method", value: transaction.paymentMode.rawValue)
                LabeledContent("Date & Time", value: transaction.date.formatted(date: .long, time: .shortened))
            }
            
            if !transaction.notes.isEmpty {
                Section("Notes") {
                    Text(transaction.notes)
                }
            }
            
            Section {
                Button(role: .destructive) {
                    showingDeleteConfirmation = true
                } label: {
                    Label("Delete Transaction", systemImage: "trash")
                        .frame(maxWidth: .infinity, alignment: .center)
                }
            }
        }
        .navigationTitle("Details")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button("Edit") {
                    showingEditSheet = true
                }
            }
        }
        .sheet(isPresented: $showingEditSheet) {
            AddEditTransactionView(transactionToEdit: transaction)
        }
        .confirmationDialog("Delete this transaction?", isPresented: $showingDeleteConfirmation, titleVisibility: .visible) {
            Button("Delete", role: .destructive) {
                viewModel.deleteTransaction(transaction, context: modelContext)
                dismiss()
            }
            Button("Cancel", role: .cancel) {}
        }
    }
}
