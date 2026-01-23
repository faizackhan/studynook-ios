//
//  SignUpView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//

import SwiftUI

struct SignUpView: View {
    @ObservedObject var vm: AuthViewModel
    @Environment(\.dismiss) private var dismiss

    @State private var showSuccess = false

    var body: some View {
        VStack(spacing: 16) {
            Text("Create Account")
                .font(.custom("YuseiMagic-Regular", size: 28))
                .foregroundColor(Color("BrandPrimary"))

            TextField("Email", text: $vm.email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $vm.password)
                .textFieldStyle(.roundedBorder)

            if let error = vm.error {
                Text(error)
                    .foregroundColor(.red)
                    .font(.footnote)
            }

            Button {
                Task {
                    await vm.signUp()
                    if vm.error == nil { showSuccess = true }
                }
            } label: {
                Text(vm.isLoading ? "Creating..." : "Sign Up")
                    .font(.custom("YuseiMagic-Regular", size: 22))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color("BrandPrimary"))
                    .cornerRadius(16)
            }
            .disabled(vm.isLoading)

            if showSuccess {
                Text("✅ Account created! Check your email to confirm, then sign in.")
                    .font(.footnote)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)

                Button("Back to Sign In") {
                    dismiss()
                }
                .font(.footnote)
                .fontWeight(.semibold)
            }

            Spacer()
        }
        .padding()
    }
}
