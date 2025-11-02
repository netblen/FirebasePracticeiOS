//
//  AppUser.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import Foundation

struct AppUser: Codable, Identifiable {
    var id: String?
    
    let email: String
    
    var displayName: String
    
    var isActive: Bool = true
    
    init(email: String, displayName: String) {
        self.email = email
        self.displayName = displayName
    }
}
