//
//  EmailSignUpViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 10/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class EmailSignUpViewController: UIViewController {
    
    
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var nameTextField: UITextField!
    
    @IBOutlet weak var emailTextField: UITextField!
    
    
    @IBOutlet weak var phoneNumberTextField: UITextField!
    
    
    @IBOutlet weak var sendButton: ActualGradientButton!
    
    @IBOutlet weak var closeImage: UIImageView!
    
    @IBAction func sendButtonClicked(_ sender: Any) {
        
      
        if(nameTextField.text == ""){
            showMissingFieldsDialog(fieldNameRaw:"name")
            return
        }
        
        if(emailTextField.text ==  ""){
            showMissingFieldsDialog(fieldNameRaw: "email")
            return
        }
        
        if(phoneNumberTextField.text == ""){
            showMissingFieldsDialog(fieldNameRaw: "phone_number")
            return
        }
        
        let name = nameTextField.text
        let email = emailTextField.text
        let phoneNumber = phoneNumberTextField.text
               
          
        uploadDetailsToRealtimeDb(name: name!, email: email!, phoneNumber: phoneNumber!)
        
        navigationController?.popViewController(animated: true)

       dismiss(animated: true, completion: nil)
        
    }
    
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setUpViews()
        
        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: UIResponder.keyboardWillShowNotification, object: nil)
          NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: UIResponder.keyboardWillHideNotification, object: nil)


        // Close image
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(closeTapped(tapGestureRecognizer:)))
          closeImage.isUserInteractionEnabled = true
          closeImage.addGestureRecognizer(tapGestureRecognizer)




    }
    
    @objc func closeTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        
        print("2124: closeTapped")
        dismiss(animated: true, completion: nil)
  
        
    }

    @objc func keyboardWillShow(notification: NSNotification) {
        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
            if self.view.frame.origin.y == 0 {
                self.view.frame.origin.y -= keyboardSize.height
            }
        }
    }

    @objc func keyboardWillHide(notification: NSNotification) {
        if self.view.frame.origin.y != 0 {
            self.view.frame.origin.y = 0
        }
    }
    
    func setUpViews(){
        
        titleLabel.text = NSLocalizedString("subscribe_to_list", comment: "")
        nameTextField.placeholder = NSLocalizedString("name", comment: "")
        emailTextField.placeholder = NSLocalizedString("email", comment: "")
        phoneNumberTextField.placeholder = NSLocalizedString("phone_number", comment: "")
        sendButton.setTitle(NSLocalizedString("send", comment: ""), for: .normal)
    }
    
    
    
    
}
