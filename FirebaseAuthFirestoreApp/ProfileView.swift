//
//  ProfileView.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import SwiftUI
import FirebaseAuth

struct ProfileView: View {
    
    @EnvironmentObject var authManager: AuthManager
    
    @State private var newDisplayName: String = ""
    @State private var updateMessage: String?
    @State private var isLoading: Bool = false
    
    var body: some View {
        VStack(spacing: 25) {
            
            Text("Welcome, \(authManager.appUser?.displayName ?? "User")!")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text("Email:")
                        .fontWeight(.medium)
                    Text(authManager.appUser?.email ?? "N/A")
                }
                HStack {
                    Text("Name:")
                        .fontWeight(.medium)
                    Text(authManager.appUser?.displayName ?? "N/A")
                }
            }
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(10)
            .shadow(radius: 2)
            
            Button {
                authManager.logout()
            } label: {
                Text("Close Session")
                    .foregroundStyle(.white)
                    .padding()
                    .frame(maxWidth: 300)
                    .background(.red)
                    .cornerRadius(10)
            }
            .padding(.top, 40)
        }
        .padding(.horizontal)
        .onAppear {
            newDisplayName = authManager.appUser?.displayName ?? ""
        }
        .navigationTitle("Perfil")
    }
}

