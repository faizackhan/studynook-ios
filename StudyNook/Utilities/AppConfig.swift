//
//  AppConfig.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-19.
//


import Foundation

enum AppConfig {
    static var supabaseURL: URL {
        guard let s = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_URL") as? String,
              let url = URL(string: s) else {
            fatalError("Missing SUPABASE_URL")
        }
        return url
    }

    static var supabaseAnonKey: String {
        guard let key = Bundle.main.object(forInfoDictionaryKey: "SUPABASE_ANON_KEY") as? String else {
            fatalError("Missing SUPABASE_ANON_KEY")
        }
        return key
    }
}
