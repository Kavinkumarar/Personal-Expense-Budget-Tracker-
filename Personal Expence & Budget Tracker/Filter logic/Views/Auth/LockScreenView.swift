//
//  LockScreenView.swift
//  MyApp
//
//  Created by KCEMAC14 on 27/11/26.
//

import SwiftUI

struct LockScreenView: View {
    @ObservedObject var viewModel: AuthViewModel
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 64))
                .foregroundStyle(.blue)
            
            Text("Expense & Budget Tracker")
                .font(.title2.bold())
            
            Text("Authenticate to view your financial records")
                .font(.subheadline)
                .foregroundStyle(.secondary)
            
            Button(action: {
                viewModel.triggerBiometricAuth()
            }) {
                Label("Unlock with Face ID / Touch ID", systemImage: "faceid")
                    .font(.headline)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 32)
            
            if viewModel.showPinFallback {
                VStack(spacing: 12) {
                    Divider().padding(.vertical, 8)
                    
                    Text("Or enter 4-Digit PIN (Default: 1234)")
                        .font(.caption)
                        .foregroundStyle(.secondary)
                    
                    SecureField("4-Digit PIN", text: $viewModel.pinInput)
                        .keyboardType(.numberPad)
                        .multilineTextAlignment(.center)
                        .padding()
                        .background(Color(.secondarySystemBackground))
                        .cornerRadius(10)
                        .frame(width: 180)
                    
                    Button("Verify PIN") {
                        viewModel.verifyPIN()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding(.horizontal, 32)
            }
            
            if let error = viewModel.errorMessage {
                Text(error)
                    .font(.caption)
                    .foregroundStyle(.red)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
            }
            
            Spacer()
        }
        .onAppear {
            viewModel.triggerBiometricAuth()
        }
    }
}
