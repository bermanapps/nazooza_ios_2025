//
//  ViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/04/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class ViewController: UIViewController {
    
    @IBOutlet var parentViewBackground: UIView!
    
    override func viewDidLoad() {
        
        super.viewDidLoad()
        
        checkUserLogin()
        
        print(NSLocalizedString("continue_text", comment: ""))
        
        
    }
    
    func checkUserLogin(){
        
        if !isUserLoggedIn(){
            
            signInUserAnonymously(callback: { (successfulLogin: Bool) -> Void in
                
                // Sign in successful:
                print("2124.ViewController: successful Anonymous Login:\(successfulLogin)")
                self.parentViewBackground.backgroundColor = UIColor.white
                
                
            })
            
            
        }else{
            
            print("2124.ViewController: User already logged in")
            self.parentViewBackground.backgroundColor = UIColor.white
            
        }
        
        
    }
    
    @IBAction func logOutButton(_ sender: Any) {
        
        logUserOut()
        
        
    }
    
    
    @IBAction func changeNameButton(_ sender: Any) {
        // set users secure name (to allow database reads
        
        let displayName = "userAuthenticForSecurity"
        
        let changeRequest = Auth.auth().currentUser?.createProfileChangeRequest()
        
        changeRequest!.displayName = displayName
        
        
        changeRequest!.commitChanges { (error) in
            
            if let error = error {
                print("2124.ViewController: Name change failed:", error.localizedDescription)
                
                
            } else {
                
                print("2124.ViewController: Name change successful")
                Auth.auth().currentUser?.getIDToken(){ (idToken, error) in
                    if error == nil, let token = idToken {
                        print("2124.ViewController: getIDToken \(token)")
                    }else{
                        //error handling
                    }

                }
            }
            
        }
    }
        
        @IBAction func signInAnonymouslyButton(_ sender: Any) {
            
            signInUserAnonymously(callback: { (successfulLogin: Bool) -> Void in
                
                // Sign in successful:
                print("2124.ViewController: successful Anonymous Login:\(successfulLogin)")
                self.parentViewBackground.backgroundColor = UIColor.white
                
                
            })
            
        }
        
        
        @IBAction func readTotalNumberAgentsButton(_ sender: Any) {
            

            
        }
        
        
        @IBAction func getUesrsDisplayName(_ sender: Any) {
            
//            print("2124.ViewController: displayName: \(Auth.auth().currentUser?.displayName)")
            
            Auth.auth().currentUser?.reload()
            //
            Auth.auth().currentUser?.getIDToken(completion: { (_, _) in
                print("2124.ViewController: displayName (getIDToken): \(Auth.auth().currentUser?.displayName ?? "default_name")")
            })
            
        }
        
        
    
    @IBAction func isAnonymous(_ sender: Any) {
        
//        guard let user = authResult?.user else { return }
//        let isAnonymous = user.isAnonymous  // true
//        let uid = user.uid
        
        print("User ui: \(Auth.auth().currentUser?.uid ?? "default_value")")
        
        
    }
    
    
        
        
        
        
}

