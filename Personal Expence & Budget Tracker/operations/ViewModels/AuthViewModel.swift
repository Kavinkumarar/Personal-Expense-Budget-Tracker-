

import Foundation
import SwiftUI
import Foundation
import SwiftUI
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var isAuthenticated: Bool = false
    @Published var pinInput: String = ""
    @Published var errorMessage: String?
    @Published var showPinFallback: Bool = false
    
    private let authService = BiometricAuthService()
    private let defaultPIN = "1234"
    
    func triggerBiometricAuth() {
        errorMessage = nil
        authService.authenticateUser { [weak self] success, error in
            guard let self = self else { return }
            if success {
                self.isAuthenticated = true
            } else {
                self.errorMessage = error
                self.showPinFallback = true
            }
        }
    }
    
    func verifyPIN() {
        let trimmed = pinInput.trimmingCharacters(in: .whitespacesAndNewlines)
        guard trimmed.count == 4, trimmed.allSatisfy({ $0.isNumber }) else {
            errorMessage = "Please enter a valid 4-digit numeric PIN."
            return
        }
        
        if trimmed == defaultPIN {
            errorMessage = nil
            isAuthenticated = true
        } else {
            errorMessage = "Incorrect PIN. Hint: Use 1234"
            pinInput = ""
        }
    }
}
