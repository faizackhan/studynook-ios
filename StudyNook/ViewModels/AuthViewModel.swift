import Foundation
import Supabase
import Combine

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var error: String?
    @Published var isLoading: Bool = false
    @Published var isSignedIn: Bool = false

    private let client = SupabaseService.shared.client

    func signUp() async {
        error = nil
        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await client.auth.signUp(email: email, password: password)
            // If you have "Confirm email" ON in Supabase:
            // user must confirm email before sign-in works.
        } catch {
            self.error = error.localizedDescription
        }
    }

    func signIn() async {
        error = nil
        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await client.auth.signIn(email: email, password: password)
            isSignedIn = true
        } catch {
            self.error = error.localizedDescription
        }
    }

    func signOut() async {
        error = nil
        do {
            try await client.auth.signOut()
            isSignedIn = false
        } catch {
            self.error = error.localizedDescription
        }
    }
}
