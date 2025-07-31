//
//  DepartureCountryViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit



class DepartureCountryViewController: UIViewController, communicationDepartureCountry {
    
    
    
    
    
    
    //    @IBOutlet weak var welcomeLabel: UILabel!
    
    @IBOutlet weak var chooseDepartureLabel: UILabel!
    
    @IBOutlet weak var chosenCountryLabel: UILabel!
    
    @IBOutlet weak var changeButton: UIButton!
    
    @IBOutlet weak var saveButton: UIButton!
    
    @IBOutlet weak var introLabel: UILabel!
    
    var departureCountry = ""
    
    override func viewDidLoad() {
        super.viewDidLoad()
        translateText()
        chosenCountryLabel.text = departureCountry
       saveButton.layer.cornerRadius = 5
        let countryFromPrefs = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
        print("2124: countryFromPrefs \(countryFromPrefs)")
        
        if(countryFromPrefs == nil){
            departureCountry = "Israel"
            chosenCountryLabel.text = "ישראל"
        } else{
            
            if(countryFromPrefs == "Israel"){
                chosenCountryLabel.text = "ישראל"
                departureCountry = "Israel"
            }else{
                chosenCountryLabel.text = countryFromPrefs
                departureCountry = countryFromPrefs!
            }
        }
    }
    
    override func viewWillAppear(_ animated: Bool) {
        //        setGradientBackground()
        super.viewWillAppear(animated)
    }
    
    func translateText(){
        //        welcomeLabel.text = NSLocalizedString("welcome", comment: "")
        chooseDepartureLabel.text = NSLocalizedString("please_choose_departure_country", comment: "")
        introLabel.text =  NSLocalizedString("departure_intro", comment: "")
        changeButton.setTitle(NSLocalizedString("change_departure_country", comment: ""), for: .normal)
        saveButton.setTitle(NSLocalizedString("save", comment: ""), for: .normal)
    }
    
    
    func setGradientBackground() {
        let colorTop = UIColor.colorPrimaryOrange().cgColor
        let colorBottom = UIColor.colorPrimaryPurple().cgColor
        let gradientLayer = CAGradientLayer()
        gradientLayer.colors = [colorTop, colorBottom]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
        gradientLayer.frame = self.view.bounds
        self.view.layer.insertSublayer(gradientLayer, at:0)
    }
    
    @IBAction func changeClicked(_ sender: Any) {
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        
        let chooseCountryVC = storyBoard.instantiateViewController(withIdentifier: "ChooseCountryViewController") as! ChooseCountryViewController
        
        chooseCountryVC.departureViewController = true
        
        chooseCountryVC.modalPresentationStyle = .fullScreen
        
        chooseCountryVC.depatureDelegate = self
        
        self.present(chooseCountryVC, animated:true, completion:nil)
    }
    
    func backToDepartureFromChooseCountry(_ country: String) {
        print("2124: backToDepartureFromChooseCountry: \(country)")
        chosenCountryLabel.text = country
       
        if(country=="ישראל"){
            departureCountry = "Israel"
        }else{
            departureCountry = country
        }
        UserDefaultsHelper.setData(value: departureCountry, key: .departureCountry)
        unsubscribeFromCurrentTopic()
        subscribeToAllNotifications()
        UserDefaultsHelper.setData(value: 0, key: .notificationsSetting)
    }
    
    @IBAction func savePressed(_ sender: Any) {
        print("2124: Departure country chosen: \(departureCountry)")
        UserDefaultsHelper.setData(value: departureCountry, key: .departureCountry)
        subscribeToAllNotifications()
        UserDefaultsHelper.setData(value: 0, key: .notificationsSetting)
        openLoadDealsViewController()

    }
    }

extension DepartureCountryViewController {
    
    @IBAction func linkButton(sender:UIButton){
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
               let newViewController = storyBoard.instantiateViewController(withIdentifier: "UsersTermsConditionsViewController") as! UsersTermsConditionsViewController
               newViewController.modalPresentationStyle = .fullScreen
               self.present(newViewController, animated: true, completion: nil)
    }
}
