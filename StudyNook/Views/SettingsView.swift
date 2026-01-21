//
//  SettingsView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//

import SwiftUI

struct SettingsView: View {
    @ObservedObject var vm: AuthViewModel

    var body: some View {
        VStack(spacing: 16) {
            Text("Settings")
                .font(.custom("YuseiMagic-Regular", size: 24))
                .bold()
                .foregroundColor(Color("BrandPrimary"))


            Button("Sign Out") {
                Task { await vm.signOut() }  // <-- sets isSignedIn = false
            }
            .buttonStyle(.borderedProminent)

            Spacer()
        }
        .padding()
    }
}
