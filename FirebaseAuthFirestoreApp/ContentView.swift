//
//  ContentView.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var authManager: AuthManager
    
    var body: some View {
        NavigationView {
            if authManager.appUser != nil {
                ProfileView()
            } else {
                RegisterView()
            }
        }
    }
}

#Preview {
    ContentView().environmentObject(AuthManager())
}
