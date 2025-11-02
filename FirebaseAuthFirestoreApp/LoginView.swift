//
//  LoginView.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    @EnvironmentObject var authManager : AuthManager
    @State private var errorMessage: String?
    @State private var isLoading: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Log In")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.bottom, 20)
            
            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
            
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            if let errorMessage = errorMessage{
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.caption)
                    .multilineTextAlignment(.center)
            }
            
            Button(action: handleLogin) {
                HStack {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Login")
                    }
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .cornerRadius(10)
            }
            .disabled(isLoading)
            .padding(.top)
            
            NavigationLink(destination: RegisterView().navigationTitle("Register")) {
                Text("Do not you have an account? register here")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(30)
        .navigationTitle("Login")
    }
    
    private func handleLogin() {
        errorMessage = nil
        
        if email.isEmpty || password.isEmpty {
            errorMessage = "Please fill."
            return
        }
        
        isLoading = true
        
        authManager.login(email: email, password: password) { result in
            isLoading = false
            switch result {
            case .success:
                print("Login success.")
            case .failure(let error):
                errorMessage = error.localizedDescription
                print("Login failed: \(error.localizedDescription)")
            }
        }
    }
}
