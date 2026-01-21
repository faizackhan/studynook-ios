//
//  WelcomeView.swift
//  StudyNook
//
//  Created by Faiza Khan on 2026-01-20.
//


import SwiftUI

struct WelcomeView: View {
    @ObservedObject var vm: AuthViewModel

    var body: some View {
        VStack {
            Spacer()

            Image("studynook_Logo")
                .resizable()
                .scaledToFit()
                .frame(width: 360, height: 360)

            Spacer()

            NavigationLink {
                SignUpView(vm: vm)
            } label: {
                Text("Get Started")
                    .font(.custom("YuseiMagic-Regular", size: 24))
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.35, green: 0.0, blue: 0.0))
                    .cornerRadius(30)
            }
            .padding(.horizontal)

            HStack(spacing: 4) {
                Text("Already have an account?")
                    .foregroundColor(.gray)

                NavigationLink("Sign In") {
                    SignInView(vm: vm)
                }
                .fontWeight(.semibold)
            }
            .font(.footnote)
            .padding(.top, 12)

            Spacer(minLength: 30)
        }
        .padding()
    }
}
