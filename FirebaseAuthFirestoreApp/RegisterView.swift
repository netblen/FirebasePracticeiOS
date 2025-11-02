//
//  RegisterView.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import SwiftUI

struct RegisterView: View {
    @State private var email = ""
    @State private var password = ""
    @State private var displayName = ""
    
    @EnvironmentObject var authManager: AuthManager
    @State private var errorMessage: String?
    @State private var isLoading: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            
            Text("Create Account")
                .font(.largeTitle)
                .fontWeight(.semibold)
                .padding(.bottom, 20)
            
            // Email
            TextField("Email", text: $email)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
            
            // Display Name
            TextField("Name", text: $displayName)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .autocapitalization(.words)
            
            // Password
            SecureField("Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            if let errorMessage = errorMessage {
                Text(errorMessage)
                    .foregroundStyle(.red)
                    .font(.caption)
                    .multilineTextAlignment(.center)
            }
            
            Button(action: handleRegister) {
                HStack {
                    if isLoading {
                        ProgressView()
                    } else {
                        Text("Register")
                    }
                }
                .foregroundColor(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.green)
                .cornerRadius(10)
            }
            .disabled(isLoading)
            .padding(.top)
            
            NavigationLink(destination: LoginView().navigationTitle("Login")) {
                Text("Do you have an account? go here")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(30)
        .navigationTitle("Register")
    }
    
    private func handleRegister() {
        errorMessage = nil
        
        if email.isEmpty || password.isEmpty || displayName.trimmingCharacters(in: .whitespaces).isEmpty {
            errorMessage = "All fields must be filled."
            return
        }
        
        if password.count < 6 {
            errorMessage = "the password has to be at least 6 character."
            return
        }
        
        isLoading = true
        
        authManager.signUp(email: email, password: password, displayName: displayName) { result in
            isLoading = false
            switch result {
            case .success:
                print("Registration succes.")
            case .failure(let error):
                errorMessage = error.localizedDescription
                print("Registration failed: \(error.localizedDescription)")
            }
        }
    }
}
