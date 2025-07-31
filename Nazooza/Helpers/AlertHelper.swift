//
//  AlertHelper.swift
//  Nazooza
//
//  Created by Reuven Berman on 02/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import UIKit

extension UIViewController {
    
    func choosePriceDialog(title: String, callback: @escaping (String)->Void){
        let title =  NSLocalizedString(title, comment: "")
        let save = NSLocalizedString("save", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let pricePerPersonHint = NSLocalizedString("price_per_person", comment: "")
        
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        
        alert.addTextField(configurationHandler: { textField in
            textField.placeholder = pricePerPersonHint
            textField.keyboardType = UIKeyboardType.numberPad
        })
        alert.addAction(UIAlertAction(title: save, style: .default, handler: { action in
            if let priceEntered = alert.textFields?.first?.text {
                print("2124: Price Entered: \(priceEntered)")
                callback(priceEntered)
            }
        }))
        self.present(alert, animated: true)
    }
    
    func textEditDialogNumberInput(title: String, hint: String, callback: @escaping (String)->Void){
        let title =  NSLocalizedString(title, comment: "")
        let save = NSLocalizedString("save", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let pricePerPersonHint = NSLocalizedString(hint, comment: "")
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        alert.addTextField(configurationHandler: { textField in
            textField.placeholder = pricePerPersonHint
            textField.keyboardType = UIKeyboardType.numberPad
        })
        alert.addAction(UIAlertAction(title: save, style: .default, handler: { action in
            if let priceEntered = alert.textFields?.first?.text {
                print("2124: Price Entered: \(priceEntered)")
                callback(priceEntered)
            }
        }))
        self.present(alert, animated: true)
    }
    
    func chooseSaturdayFlightsDialog(callback: @escaping (Bool)->Void){
        let title =  NSLocalizedString("saturday_flights", comment: "")
        let message =  NSLocalizedString("dont_show_saturday_flights", comment: "")
        let save = NSLocalizedString("yes", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: save, style: UIAlertAction.Style.default, handler: { action in
            callback(true)
        }))
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    func showMissingFieldsDialog(fieldNameRaw: String){
        let title =  NSLocalizedString("missing_fields", comment: "")
        let message = NSLocalizedString(fieldNameRaw, comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func errorLogginInDialog(fieldName: String){
        let title =  NSLocalizedString("error", comment: "")
        let message = NSLocalizedString(fieldName, comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func passwordTooShortDialog(){
        let title =  NSLocalizedString("error", comment: "")
        let message = NSLocalizedString("six_character_password", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func emailNotValidDialog(){
        let title =  NSLocalizedString("error", comment: "")
        let message = NSLocalizedString("email_not_valid", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }

    func basicDialog(titleRaw: String){
        let title =  NSLocalizedString("error", comment: "")
        let message = NSLocalizedString(titleRaw, comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func basicDialog(titleToDisplay: String){
        let title =  NSLocalizedString("error", comment: "")
        let message = titleToDisplay
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
        self.present(alert, animated: true)
    }
    
    func emailVerificationSentDialog(callback: @escaping (Bool)->Void){
        let title =  NSLocalizedString("email_sent_please_verify", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let save = NSLocalizedString("yes", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let iHaveVerified = NSLocalizedString("i_have_verified", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: iHaveVerified, style: UIAlertAction.Style.default, handler: { action in
            callback(true)
        }))
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    func picturesRecommendedDialog(callback: @escaping (Bool)->Void){
        let title =  NSLocalizedString("its_reccommened_to_upload_pictures_to_increase_interest", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let continueWithout = NSLocalizedString("continue_without_pictures", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: continueWithout, style: UIAlertAction.Style.default, handler: { action in
            callback(true)
        }))
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
        self.present(alert, animated: true, completion: nil)
    }
    
    func finilaseDealDialog(callback: @escaping (Bool)->Void){
        let title =  NSLocalizedString("confirm_upload", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let upload = NSLocalizedString("upload", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: upload, style: UIAlertAction.Style.default, handler: { action in
            callback(true)
        }))
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
        // show the alert
        self.present(alert, animated: true, completion: nil)
    }
    
    func noConnectionDialog(callback: @escaping ()->Void){
        let title =  NSLocalizedString("no_connection", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.default, handler: { action in
            callback()
        }))
        self.present(alert, animated: true, completion: nil)
    }
    
    func errorWithOk(callback: @escaping ()->Void){
        let title =  NSLocalizedString("agent_error_relog_in", comment: "")
        let message =  NSLocalizedString("", comment: "")
        let cancel = NSLocalizedString("cancel", comment: "")
        let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
        alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.default, handler: { action in
            callback()
        }))
        self.present(alert, animated: true, completion: nil)
    }
}


