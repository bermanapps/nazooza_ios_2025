//
//  UsersTermsConditionsViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import WebKit

class UsersTermsConditionsViewController: UIViewController {
    
    @IBOutlet weak var continueButton: UIButton!
    @IBOutlet weak var acceptLabel: UILabel!
    @IBOutlet weak var userTermsTextView: UITextView!
    
    @IBOutlet weak var titleTerms: UILabel!
    
    @IBOutlet weak var acceptSwitch: UISwitch!
    
    @IBOutlet weak var termsWebView: WKWebView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        translateUI()
        uploadUsersUid (callback: { (successfulUpload: Bool) -> Void in
            print("2124:callback ui uploaded")
            // success
        })
        // Do any additional setup after loading the view.
    }
    
    func translateUI() {
        acceptLabel.text = NSLocalizedString("i_accpect_terms_conditions", comment: "")
        continueButton.setTitle(NSLocalizedString("continue", comment: ""), for: .normal)
        titleTerms.text = NSLocalizedString("terms_conditions", comment: "")
        let fileName = NSLocalizedString("full_terms_conditions_user", comment: "")
        self.setupWebView(fileName: fileName)
    }
    
    private func setupWebView(fileName: String, ext: String = "pdf") {
        if let url = Bundle.main.url(forResource: fileName, withExtension: ext) {
            let request = URLRequest(url: url)
            termsWebView.load(request)
        } else {
            print("Url not found")
        }
    }
    
    @IBAction func continuePressed(_ sender: Any) {
        if(acceptSwitch.isOn) {
            print("2124: Terms accepted saved in prefs")
            UserDefaultsHelper.setData(value: true, key: .userAcceptedTermsBool)
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            let departureCountryViewController = storyBoard.instantiateViewController(withIdentifier: "DepartureCountryViewController") as! DepartureCountryViewController
            
            departureCountryViewController.modalPresentationStyle = .fullScreen
            self.present(departureCountryViewController, animated:true, completion:nil)
            
        }else{
            
            print("2124: Terms not accecpted")
            
        }
        
        
    }
    
    
}
