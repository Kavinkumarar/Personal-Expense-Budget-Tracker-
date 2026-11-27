//
//  transactionListView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI
import SwiftData

struct TransactionListView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    @StateObject private var viewModel = TransactionViewModel()
    
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 8) {
                        Picker("Type", selection: $viewModel.selectedType) {
                            Text("All Types").tag(TransactionType?.none)
                            ForEach(TransactionType.allCases) { type in
                                Text(type.rawValue).tag(TransactionType?.some(type))
                            }
                        }
                        .pickerStyle(.menu)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(8)
                        
                        Picker("Category", selection: $viewModel.selectedCategory) {
                            Text("All Categories").tag(Category?.none)
                            ForEach(Category.allCases) { cat in
                                Text(cat.rawValue).tag(Category?.some(cat))
                            }
                        }
                        .pickerStyle(.menu)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(8)
                    }
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                }
                
                let filtered = viewModel.filteredTransactions(transactions)
                
                if filtered.isEmpty {
                    ContentUnavailableView(
                        "No Transactions Found",
                        systemImage: "tray",
                        description: Text("Try adjusting your search or filters, or add a new transaction.")
                    )
                } else {
                    List {
                        ForEach(filtered) { transaction in
                            NavigationLink(destination: TransactionDetailView(transaction: transaction)) {
                                TransactionRowView(transaction: transaction)
                            }
                            .listRowSeparator(.hidden)
                            .listRowInsets(EdgeInsets(top: 6, leading: 16, bottom: 6, trailing: 16))
                        }
                        .onDelete { indexSet in
                            for index in indexSet {
                                viewModel.deleteTransaction(filtered[index], context: modelContext)
                            }
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Transactions")
            .searchable(text: $viewModel.searchText, prompt: "Search by title")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: { showingAddSheet = true }) {
                        Image(systemName: "plus.circle.fill")
                            .font(.title2)
                    }
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddEditTransactionView()
            }
        }
    }
}
