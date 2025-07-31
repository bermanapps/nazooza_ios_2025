//
//  AgentSignUpViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore

class AgentSignUpViewController: UIViewController {
    
    
    
    @IBOutlet weak var whiteBackgrounView: UIView!
    
    @IBOutlet weak var emailTextField: UITextField!
    
    @IBOutlet weak var passwordTextFeild: UITextField!
    
    
    
    @IBOutlet weak var signUpButtonOutlet: UIButton!
    
    
    @IBOutlet weak var backButtonOutlet: UIButton!
    
    
    @IBAction func backClicked(_ sender: Any) {
        
        navigationController?.popViewController(animated: true)
        
        dismiss(animated: true, completion: nil)
        
        
    }
    
    
    @IBAction func createAccountClicked(_ sender: Any) {
        
        let emailEntered: String = emailTextField.text ?? "Default"
        
        if(!emailEntered.isValidEmail){
            print("2124: email not valid" )
            emailNotValidDialog()
            return
        }
        
        if(!passwordIsValid(passwordTextFeild.text ?? "def")){
            print("2124: password not valid" )
            
            passwordTooShortDialog()
            
            return
        }
        
        
        Auth.auth().createUser(withEmail: emailTextField.text!, password: passwordTextFeild.text!) { authResult, error in
            
            if error != nil {
                print("2124: registration failure")
                print("2124: \(error?.localizedDescription ?? "Defualt")")

                DispatchQueue.main.async {
                    if let err = error, self.isEmailExist(err) {
                        self.basicDialog(titleToDisplay: NSLocalizedString("email_already_in_use", comment: ""))
                    } else {
                        self.basicDialog(titleToDisplay: "\(error?.localizedDescription ?? "Defualt")" )
                    }
                }
                
            } else {
                
                print("2124: registration successful")
                
                uploadUsersUid (callback: { (successfulUpload: Bool) -> Void in
                    
                    print("2124:callback ui uploaded")
                    // success
                })
                
                self.sendVerificationMail()
                
                         
            }
            
            
            
            
            
        }
        
        
    }
    
    private func isEmailExist(_ error: Error) -> Bool {
        if let nsErr = error as? NSError,
           let name = nsErr.userInfo["FIRAuthErrorUserInfoNameKey"] as? String,
           name == "ERROR_EMAIL_ALREADY_IN_USE" {
            return true
        }
        return false
    }
    
    
    
    
    func passwordIsValid(_ passwordEntered: String)->Bool{
        
        if(passwordEntered.count>5){
            return true
        }else{
            return false
        }
        
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let gradientLayer = CAGradientLayer.nazoozaGradient()
        gradientLayer.frame = self.view.bounds
        self.view.layer.insertSublayer(gradientLayer, at:0)
        
        setUpViews()
        
        self.hideKeyboardWhenTappedAround()
        
        // Do any additional setup after loading the view.
    }
    
    
    func setUpViews(){
        
        
        
        emailTextField.placeholder = NSLocalizedString("email", comment: "")
        passwordTextFeild.placeholder = NSLocalizedString("password", comment: "")
        
        backButtonOutlet.setTitle(NSLocalizedString("back", comment: ""), for: .normal)
        
        signUpButtonOutlet.setTitle(NSLocalizedString("create_account", comment: ""), for: .normal)
        
        
        
        signUpButtonOutlet.layer.cornerRadius = signUpButtonOutlet.frame.height/2
        backButtonOutlet.layer.cornerRadius = backButtonOutlet.frame.height/2
        whiteBackgrounView.layer.cornerRadius = 10
    }
}
