import SwiftUI

struct AuthView: View {
    @EnvironmentObject var authVM: AuthViewModel
    @State private var email = ""
    @State private var password = ""
    @State private var isRegister = false

    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "leaf.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 90, height: 90)
                .foregroundColor(.green)

            Text("EcoScan")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Smart Waste Classification & Recycling Guide")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            TextField("Email", text: $email)
                .textInputAutocapitalization(.never)
                .keyboardType(.emailAddress)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)

            SecureField("Password (min 6 characters)", text: $password)
                .textFieldStyle(.roundedBorder)

            if !authVM.errorMessage.isEmpty {
                Text(authVM.errorMessage)
                    .font(.footnote)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
            }

            Button {
                if isRegister {
                    authVM.signUp(email: email, password: password)
                } else {
                    authVM.signIn(email: email, password: password)
                }
            } label: {
                Text(isRegister ? "Create Account" : "Sign In")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }
            .disabled(email.isEmpty || password.count < 6)
            .opacity(email.isEmpty || password.count < 6 ? 0.5 : 1)

            Button(isRegister ? "Already have an account? Sign In" : "New here? Register") {
                isRegister.toggle()
                authVM.errorMessage = ""
            }
            .font(.footnote)
        }
        .padding()
    }
}
