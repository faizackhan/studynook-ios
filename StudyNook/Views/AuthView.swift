import SwiftUI

struct AuthView: View {
    @StateObject private var vm = AuthViewModel()

    var body: some View {
        NavigationStack {
            VStack(spacing: 14) {
                Text("studyNook").font(.largeTitle).bold()

                TextField("Email", text: $vm.email)
                    .textInputAutocapitalization(.never)
                    .keyboardType(.emailAddress)
                    .textFieldStyle(.roundedBorder)

                SecureField("Password", text: $vm.password)
                    .textFieldStyle(.roundedBorder)

                if let error = vm.error {
                    Text(error).foregroundStyle(.red).font(.footnote)
                }

                Button {
                    Task { await vm.signIn() }
                } label: {
                    Text(vm.isLoading ? "Signing in..." : "Sign In")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .disabled(vm.isLoading)

                Button {
                    Task { await vm.signUp() }
                } label: {
                    Text(vm.isLoading ? "Signing up..." : "Sign Up")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .disabled(vm.isLoading)

                Spacer()
            }
            .padding()
            .navigationDestination(isPresented: $vm.isSignedIn) {
                VStack(spacing: 12) {
                    Text("Signed in ✅").font(.title2).bold()
                    Button("Sign Out") { Task { await vm.signOut() } }
                        .buttonStyle(.borderedProminent)
                }
                .padding()
            }
        }
    }
}
