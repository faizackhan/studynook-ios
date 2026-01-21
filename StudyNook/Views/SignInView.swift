//
//  SignInView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//

import SwiftUI

struct SignInView: View {
    @ObservedObject var vm: AuthViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Sign In").font(.custom("YuseiMagic-Regular", size: 24))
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
                Task { await vm.signIn() }   // <-- sets vm.isSignedIn = true on success
            } label: {
                Text(vm.isLoading ? "Signing in..." : "Sign In")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .disabled(vm.isLoading)

            Spacer()
        }
        .padding()
    }
}
