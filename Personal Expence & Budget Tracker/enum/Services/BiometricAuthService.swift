 

import LocalAuthentication
import Foundation

final class BiometricAuthService {
    func authenticateUser(completion: @escaping (Bool, String?) -> Void) {
        let context = LAContext()
        var error: NSError?
        
        if context.canEvaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, error: &error) {
            let reason = "Unlock to access your expense & budget records"
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: reason) { success, authError in
                DispatchQueue.main.async {
                    if success {
                        completion(true, nil)
                    } else {
                        completion(false, authError?.localizedDescription ?? "Biometric authentication failed.")
                    }
                }
            }
        } else {
            DispatchQueue.main.async {
                completion(false, "Biometrics unavailable. Please use your 4-digit PIN.")
            }
        }
    }
}
