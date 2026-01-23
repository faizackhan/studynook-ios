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
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                // MARK: - Title
                Text("Settings")
                    .font(.custom("YuseiMagic-Regular", size: 36))
                    .foregroundColor(Color("BrandPrimary"))
                    .padding(.top, 20)

                // MARK: - User Card
                HStack(spacing: 16) {
                    Circle()
                        .fill(Color.white)
                        .frame(width: 56, height: 56)

                    VStack(alignment: .leading, spacing: 4) {
                        Text("User Name")
                            .font(.headline)
                            .foregroundColor(Color("BrandPrimary"))

                        Text("User.Name@gmail.com")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    Spacer()
                }
                .padding()
                .background(Color.gray.opacity(0.25))
                .cornerRadius(18)

                // MARK: - General Settings
                sectionTitle("General Settings")

                settingsCard {
                    settingsRow("Edit profile")
                    divider()
                    settingsRow("Privacy")
                    divider()
                    settingsRow("Appearance")
                }

                // MARK: - Support
                sectionTitle("Support")

                settingsCard {
                    settingsRow("About")
                    divider()
                    settingsRow("Tutorial")
                }

                // MARK: - Log Out
                Button {
                    Task { await vm.signOut() }
                } label: {
                    Text("Log Out")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue.opacity(0.6))
                        .cornerRadius(18)
                }
                .padding(.top, 10)

                // MARK: - Danger Zone
                HStack {
                    Image(systemName: "exclamationmark.triangle")
                    Text("Danger Zone")
                    Image(systemName: "exclamationmark.triangle")
                }
                .font(.subheadline)
                .foregroundColor(Color("BrandPrimary"))
                .frame(maxWidth: .infinity)
                .padding(.top, 30)

                Button {
                    // TODO: delete account
                } label: {
                    Text("Delete Account")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red.opacity(0.6))
                        .cornerRadius(18)
                }

                Spacer(minLength: 40)
            }
            .padding(.horizontal)
        }
        .background(Color(.systemGroupedBackground))
    }
}

// MARK: - Reusable Components

private func sectionTitle(_ title: String) -> some View {
    Text(title)
        .font(.headline)
        .foregroundColor(Color("BrandPrimary"))
}

private func settingsRow(_ title: String) -> some View {
    HStack {
        Text(title)
            .foregroundColor(Color("BrandPrimary"))
            .font(.body)
        Spacer()
        Image(systemName: "chevron.right")
            .foregroundColor(.gray)
    }
    .padding(.vertical, 12)
}

private func settingsCard<Content: View>(@ViewBuilder content: () -> Content) -> some View {
    VStack(spacing: 0) {
        content()
    }
    .padding(.horizontal)
    .background(Color.gray.opacity(0.25))
    .cornerRadius(18)
}

private func divider() -> some View {
    Divider()
}
