//
//  DashboardView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query(sort: \Transaction.date, order: .reverse) private var transactions: [Transaction]
    @StateObject private var viewModel = DashboardViewModel()
    
    @State private var showingAddSheet = false
    @State private var showingBudgetAlert = false
    @State private var newBudgetText = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    SummaryCardView(
                        totalBudget: viewModel.totalMonthlyBudget,
                        totalSpent: viewModel.totalSpent(from: transactions),
                        remaining: viewModel.remainingBalance(from: transactions),
                        onEditBudget: {
                            newBudgetText = String(format: "%.0f", viewModel.totalMonthlyBudget)
                            showingBudgetAlert = true
                        }
                    )
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Category Budget Status")
                            .font(.headline)
                        
                        ForEach(viewModel.categorySummaries(from: transactions)) { summary in
                            CategoryBudgetRowView(summary: summary)
                        }
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Recent Transactions")
                                .font(.headline)
                            Spacer()
                        }
                        
                        if transactions.isEmpty {
                            Text("No transactions yet. Tap + to add one.")
                                .font(.subheadline)
                                .foregroundStyle(.secondary)
                                .frame(maxWidth: .infinity, alignment: .center)
                                .padding()
                        } else {
                            ForEach(transactions.prefix(5)) { transaction in
                                NavigationLink(destination: TransactionDetailView(transaction: transaction)) {
                                    TransactionRowView(transaction: transaction)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                }
                .padding()
            }
            .navigationTitle("Dashboard")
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
            .alert("Update Monthly Budget", isPresented: $showingBudgetAlert) {
                TextField("Amount in ₹", text: $newBudgetText)
                    .keyboardType(.decimalPad)
                Button("Save") {
                    if let val = Double(newBudgetText), val > 0 {
                        viewModel.totalMonthlyBudget = val
                    }
                }
                Button("Cancel", role: .cancel) {}
            }
        }
    }
}
