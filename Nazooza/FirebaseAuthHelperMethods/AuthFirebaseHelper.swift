//
//  AuthFirebaseHelper.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/04/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import Firebase
import FirebaseFirestore

func  isUserLoggedIn()->Bool{
    
    if Auth.auth().currentUser != nil {
        print("2124: User is signed in.")
        return true
        
    } else {
        print("2124: No user is signed in.")
        return false
    }
    
}

func signInUserAnonymously(callback: @escaping ((Bool) )->Void){
    
    print("2124.AuthFirebaseHelper: Signing in user anonymously")
    
    Auth.auth().signInAnonymously() { (authResult, error)  in
        
        if let error = error {
            print("2124.AuthFirebaseHelper: Sign in failed:", error.localizedDescription)
            
            
        } else {
            print ("2124.AuthFirebaseHelper: Signed in successfully anonymously")
            
            print ("2124.AuthFirebaseHelper: Uid: \(Auth.auth().currentUser!.uid)")
            
            
            callback(true)
            
        }
        
    }
    
}


func uploadUsersUid(callback: @escaping ((Bool) )->Void){
    
    
    
    Firestore.firestore().collection(DatabaseConstants.DB_UID_COLLECTION).document(Auth.auth().currentUser?.uid ?? "Default").setData([
        "Uid": "\(Auth.auth().currentUser?.uid ?? "Default")"
        
    ]) { err in
        
        if let err = err {
            
            print("Error writing document: \(err)")
            
        } else {
            
            print("Users Ui Successfully Uploaded!")
            callback(true)
            
        }
    }
    
    
    
}





func logUserOut(){
    
    try! Auth.auth().signOut()
    print("2124.AuthFirebaseHelper: Signed out")
    
}



