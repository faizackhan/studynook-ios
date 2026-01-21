import SwiftUI

struct WelcomeView: View {
    var body: some View {
        VStack {
            Spacer()

            Image("studynook_logo")
                .resizable()
                .scaledToFit()
                .frame(width: 140, height: 140)

            Text("STUDYNOOK")
                .font(.title)
                .fontWeight(.semibold)
                .padding(.top, 8)

            Spacer()

            Button(action: {
                // later → navigate to Sign Up
            }) {
                Text("Get Started")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(red: 0.35, green: 0.0, blue: 0.0)) // dark red
                    .cornerRadius(30)
            }
            .padding(.horizontal)

            HStack(spacing: 4) {
                Text("Already have an account?")
                    .foregroundColor(.gray)

                Button("Sign In") {
                    // later → navigate to Sign In
                }
                .fontWeight(.semibold)
            }
            .font(.footnote)
            .padding(.top, 12)

            Spacer(minLength: 30)
        }
        .padding()
        .background(Color.white)
    }
}
