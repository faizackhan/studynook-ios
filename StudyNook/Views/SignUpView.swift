//
//  SignUpView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//

import SwiftUI

struct SignUpView: View {
    @ObservedObject var vm: AuthViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Create Account")
                .font(.custom("YuseiMagic-Regular", size: 24))
                .bold()
                .foregroundColor(Color("BrandPrimary"))

            TextField("Email", text: $vm.email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .textFieldStyle(.roundedBorder)

            SecureField("Password", text: $vm.password)
                .textFieldStyle(.roundedBorder)

            if let error = vm.error {
                Text(error).foregroundColor(.red).font(.footnote)
            }

            Button {
                Task { await vm.signUp() }
            } label: {
                Text(vm.isLoading ? "Signing up..." : "Sign Up")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(vm.isLoading)
            
            Text("Sign In Instead?")
                .font(.custom("YuseiMagic-Regular", size: 8))
                .bold()
                .foregroundColor(.secondary)
            

            Text("If email confirmation is on, check your inbox before signing in.")
                .font(.footnote)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.top, 8)

            Spacer()
        }
        .padding()
    }
}
