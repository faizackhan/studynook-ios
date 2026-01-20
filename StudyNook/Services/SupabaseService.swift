//
//  SupabaseService.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-19.
//


import Supabase

final class SupabaseService {
    static let shared = SupabaseService()

    let client: SupabaseClient

    private init() {
        client = SupabaseClient(
            supabaseURL: AppConfig.supabaseURL,
            supabaseKey: AppConfig.supabaseAnonKey
        )
    }
}
