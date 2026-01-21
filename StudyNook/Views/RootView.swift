//
//  RootView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//

import SwiftUI

struct RootView: View {
    @StateObject private var vm = AuthViewModel()

    var body: some View {
        Group {
            if vm.isSignedIn {
                MainTabView(vm: vm)
            } else {
                NavigationStack {
                    WelcomeView(vm: vm)
                }
            }
        }
    }
}
