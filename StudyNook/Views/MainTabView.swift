//
//  MainTabView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//


import SwiftUI

struct MainTabView: View {
    @ObservedObject var vm: AuthViewModel

    var body: some View {
        TabView {
            NavigationStack { HomeView() }
                .tabItem { Image(systemName: "house"); Text("Home") }

            NavigationStack { FocusView() }
                .tabItem { Image(systemName: "checklist"); Text("Focus") }

            NavigationStack { ScheduleView() }
                .tabItem { Image(systemName: "calendar"); Text("Schedule") }

            NavigationStack { WellnessView() }
                .tabItem { Image(systemName: "heart"); Text("Wellness") }

            NavigationStack { SettingsView(vm: vm) }
                .tabItem { Image(systemName: "gearshape"); Text("Settings") }
        }
    }
}

