//
//  File.swift
//  FirebaseAuthFirestoreApp
//
//  Created by netblen on 28-10-2025.
//

import Foundation
import Combine
import FirebaseAuth
import FirebaseFirestore

class AuthManager: ObservableObject {
    private let db = Firestore.firestore()
    @Published var appUser: AppUser?
    
    private var currentUserID: String? {
        return Auth.auth().currentUser?.uid
    }
    
    init() {
        if Auth.auth().currentUser != nil {
            fetchCurrentAppUser()
        }
    }
    
    func fetchCurrentAppUser() {
        guard let userID = currentUserID else {
            self.appUser = nil
            return
        }
        
        let docRef = db.collection("users").document(userID)
        
        docRef.getDocument { snapshot, error in
            if let error = error {
                self.appUser = nil
                return
            }
            
            guard let snapshot = snapshot, snapshot.exists else {
                self.appUser = nil
                return
            }
            
            do {
                var userProfile = try snapshot.data(as: AppUser.self)
                userProfile.id = snapshot.documentID
                
                self.appUser = userProfile
            } catch {
                self.appUser = nil
            }
        }
    }
    
    func signUp(email: String, password: String, displayName: String, completion: @escaping (Result<AppUser, Error>) -> Void) {
        
        Auth.auth().createUser(withEmail: email, password: password) { [weak self] authResult, authError in
            guard let self = self else { return }
            
            if let authError = authError {
                completion(.failure(authError))
                return
            }
            
            guard let user = authResult?.user else { return }
            
            var newUserProfile = AppUser(email: email, displayName: displayName)
            newUserProfile.id = user.uid
            
            do {
                try self.db.collection("users").document(user.uid).setData(from: newUserProfile)
                
                self.appUser = newUserProfile
                completion(.success(newUserProfile))
                
            } catch let firestoreError {
                try? Auth.auth().signOut()
                completion(.failure(firestoreError))
            }
        }
    }
    
    func login(email: String, password: String, completion: @escaping (Result<AppUser, Error>) -> Void) {
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] result, error in
            guard let self = self else { return }
            
            if let error = error {
                completion(.failure(error))
            } else {
                self.fetchCurrentAppUser()
                completion(.success(self.appUser ?? AppUser(email: email, displayName: "Cargando...")))
            }
        }
    }
    
    func logout() {
        do {
            try Auth.auth().signOut()
            self.appUser = nil
        } catch {
            print("Error when You close session: \(error.localizedDescription)")
        }
    }
}
