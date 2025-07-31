//
//  SplashScreenViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseFirestore

class SplashScreenViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        var filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
        if(filtersItemsArray.count==0){
            initFiltersArrayForFirstTime()
        } else {
            print("2124: Filter prefs set up")
        }
        
        if(isUserLoggedIn()) {
            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
                let userAcceptedTerms = UserDefaultsHelper.getData(type: Bool.self, forKey: .userAcceptedTermsBool)
                if(userAcceptedTerms ?? false){
                    // user accepted terms
                    print("2124: User accpeted terms")
                    let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
                    let newViewController = storyBoard.instantiateViewController(withIdentifier: "GetDealsViewController") as! GetDealsViewController
                    newViewController.modalPresentationStyle = .fullScreen
                    self.present(newViewController, animated: true, completion: nil)
                }else{
                    // user didn't accept terms
                    print("2124: User didn't accept terms yet")
                    initFiltersArrayForFirstTime()
                    self.navigateToTermsViewController()
                }
            })
        } else {
            signInUserAnonymously(callback: { (successfulLogin: Bool) -> Void in
                // Sign in successful:
                print("2124.SplashScreenViewController: successful Anonymous Login:\(successfulLogin)")
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
                    self.navigateToTermsViewController()
                })
            })
        }
    }
    
    func navigateToTermsViewController(){
//        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
//        let newViewController = storyBoard.instantiateViewController(withIdentifier: "UsersTermsConditionsViewController") as! UsersTermsConditionsViewController
//        newViewController.modalPresentationStyle = .fullScreen
//        self.present(newViewController, animated: true, completion: nil)
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        let departureCountryViewController = storyBoard.instantiateViewController(withIdentifier: "DepartureCountryViewController") as! DepartureCountryViewController
        departureCountryViewController.modalPresentationStyle = .fullScreen
        self.present(departureCountryViewController, animated:true, completion:nil)
    }
    
    
}
