//
//  AuthViewModel.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-19.
//


import Supabase

@MainActor
final class AuthViewModel: ObservableObject {
    @Published var email = ""
    @Published var password = ""
    @Published var error: String?
    @Published var isSignedIn = false
    @Published var isLoading = false

    private let client = SupabaseService.shared.client

    func signUp() async {
        error = nil
        isLoading = true
        defer { isLoading = false }
        do {
            _ = try await client.auth.signUp(email: email, password: password)
        } catch {
            self.error = error.localizedDescription
        }
    }

    func signIn() async {
        error = nil
        isLoading = true
