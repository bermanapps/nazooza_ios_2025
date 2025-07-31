//
//  AgentHomePageViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseAuth
import FirebaseFirestore



class AgentHomePageViewController: UIViewController{
    
    @IBOutlet weak var versionLabel: UILabel!
    
    
    var db = Firestore.firestore()
    
    @IBOutlet weak var backToDealsButtonOutlet: UIBarButtonItem!
    
    
    @IBOutlet weak var personalDetailsButton: UIButton!
    
    @IBOutlet weak var uploadDealButton: UIButton!
    
    @IBOutlet weak var myAccountButton: UIButton!
    
    @IBOutlet weak var logOutButton: UIButton!
    
    @IBOutlet weak var subscriptionStatus: UILabel!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Do any additional setup after loading the view.
        setUpViewTitles()
        
        roundCornersLogOut()
        
        subscriptionStatus.text = ""
        
        checkSubscriptionStatus()
        
        print("2124: Agent email verified: \(Auth.auth().currentUser?.isEmailVerified)")
        
        let appVersion = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String
        
        versionLabel.text = appVersion
        
    }

    
    @IBAction func backToDealsClicked(_ sender: Any) {
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "GetDealsViewController") as! GetDealsViewController
        newViewController.modalPresentationStyle = .fullScreen
        self.present(newViewController, animated: true, completion: nil)
    }
    
    @IBAction func personalDetailsTapped(_ sender: UIButton) {
        
        if !Reachability.isConnectedToNetwork(){
            print("Internet Connection Not Available!")
            
            noConnectionDialog(){
                return
            }
            
        }
        
        
        performSegue(withIdentifier: "personalDetailsSegue", sender: nil)
        
        
    }
    
    @IBAction func uploadDealTapped(_ sender: UIButton) {
        
        self.LoadingStart()
        
        sender.isUserInteractionEnabled = false
        Timer.scheduledTimer(withTimeInterval: 6, repeats: false, block: { _ in
            sender.isUserInteractionEnabled = true
        })
        
        
        print("2124: uploadDealTapped")
        
        if !Reachability.isConnectedToNetwork(){
            print("Internet Connection Not Available!")
            self.LoadingStop()
            noConnectionDialog(){
                return
            }
            
        }
        
        let agentEnteredDetails = UserDefaultsHelper.getData(type: Bool.self, forKey: .agentEnteredDetails) ?? false
        
        if(!agentEnteredDetails){
            self.LoadingStop() {
                self.basicDialog(titleRaw: "agent_detail_not_entered")
            }
            return
            
        }
        
        print("2124: Agent entered details!")
        
        
        //        checkDepartureCountry
        let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
        if(departureCountry == nil || departureCountry == ""){
            
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            let departureCountryViewController = storyBoard.instantiateViewController(withIdentifier: "DepartureCountryViewController") as! DepartureCountryViewController
            self.LoadingStop()
            departureCountryViewController.modalPresentationStyle = .fullScreen
            self.present(departureCountryViewController, animated:true, completion:nil)
            
            
        }
        
        print("2124: Departure Agent Country: \(departureCountry ?? "default_value")")
        
        
        //        Check Agent Number
        let agentNumber = UserDefaultsHelper.getData(type: Double.self, forKey: .agentNumber)
        
        if(agentNumber != nil){
            
            print("2124: Agent number nil, requeting from server")
            
            readAgentDetailsFromDb(db: db, phone: Auth.auth().currentUser?.phoneNumber ?? "DEFAULT_EMAIL", callback: { (currentAgent: Agent) -> Void in
                
                print("2124: callback agents details: \(currentAgent)")
                
                UserDefaultsHelper.setData(value: currentAgent.agentNumber, key: .agentNumber)

                UserDefaultsHelper.setData(value: currentAgent.cellPhoneNumber, key: .cellPhoneNumber)
                
                self.checkIfCanUploadDeal()
            }, noDocCallback: {() ->Void in
                
                print("2124: Error geting agent details callback")
                self.basicDialog(titleRaw: "agent_error_relog_in")
                
            })
            
            
        }
        else{
            checkIfCanUploadDeal()
        }
        
        print("2124: Agent number: \(agentNumber ?? 0)")
        
        
    }
    
    
    
    
    
    func checkIfCanUploadDeal(){
        
        
        canAgentUploadDeal(db, (Auth.auth().currentUser?.phoneNumber)!){ (canUpload: Int) -> Void in
            
            self.LoadingStop()
            
            print("2124: Can upload: \(canUpload)")

            // 0 can upload. 1 exceeded limit. 2. No subscription
            switch canUpload{
                
            case 0:
                self.performSegue(withIdentifier: "uploadDealSegue", sender: nil)
            case 1:
                self.basicDialog(titleRaw: "exceeded_upload_deals_limit")
            case 2:
                self.basicDialog(titleRaw: "no_active_subscription")
            default:
                print("2124: Default switch")
                
                
            }
            
            
            
            
        }
        
    }
    
    
    
    @IBAction func accountTapped(_ sender: UIButton) {
        
        print("2124: accountTapped")
        
        if !Reachability.isConnectedToNetwork(){
            print("Internet Connection Not Available!")
            
            noConnectionDialog(){
                return
            }
            
        }
        
        performSegue(withIdentifier: "myAccountSegue", sender: nil)
        
        
        
    }
    
    @IBAction func logOutTapped(_ sender: UIButton) {
        
        try! Auth.auth().signOut()
        
        UserDefaultsHelper.setData(value: false, key: .agentEnteredDetails)
        
        print("2124: Log out and agents details prefs false")
        
        let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
        let newViewController = storyBoard.instantiateViewController(withIdentifier: "SplashScreenViewController") as! SplashScreenViewController
        newViewController.modalPresentationStyle = .fullScreen
        self.present(newViewController, animated: true, completion: nil)
    }
      

    
    
    
    
    
    func setUpViewTitles(){
        
        backToDealsButtonOutlet.title = NSLocalizedString("back_to_deals", comment: "")
        
        personalDetailsButton.setTitle(NSLocalizedString("agents_personal_details", comment: ""), for: .normal)
        
        uploadDealButton.setTitle(NSLocalizedString("upload_new_deal", comment: ""), for: .normal)
        
        myAccountButton.setTitle(NSLocalizedString("account_details", comment: ""), for: .normal)
        
        logOutButton.setTitle(NSLocalizedString("sign_out", comment: ""), for: .normal)
        
      
        
    }
    
  
    
    func checkSubscriptionStatus(){
        
 
        
        checkWithAppleIfValidSubsciption(){validSubscription in
            
             print("2124: Callback for check subscription: Valid: \(validSubscription)")
            
            if(validSubscription){
                
                print("2124: User has valid subscription")
                self.subscriptionStatus.text = NSLocalizedString("active_subscription", comment: "")
                
                // Overiding to hide text.
                self.subscriptionStatus.text = ""
                
                
                self.updateUserAsSubscribed()
                
            }else{
                
                print("2124: User has no valid subscription")
                self.subscriptionStatus.text = NSLocalizedString("no_active_subscription", comment: "")
                
                // Overiding to hide text.
                self.subscriptionStatus.text = ""
                
                
                self.updateUserAsNotSubscribed()
            }
            
           
            
        }
        
        
        ///
        
        
    }
    
    func updateUserAsSubscribed(){
        guard let user = Auth.auth().currentUser else { return }
        print("2124: updateUserAsSubscribed called")
        let db = Firestore.firestore()
        updateAgentSubscriptionInDb(db, (user.phoneNumber)!, activeSubscription: true)
     }
        
    func updateUserAsNotSubscribed() {
        guard let user = Auth.auth().currentUser else { return }
        
        guard !user.isAnonymous else { return }
        
        // TODO update user as NOT subscribed
        print("2124: updateUserAsNOTSubscribed called")
        let db = Firestore.firestore()
        updateAgentSubscriptionInDb(db, (user.phoneNumber)!, activeSubscription: false)
     }

    func roundCornersLogOut(){
        logOutButton.layer.cornerRadius = logOutButton.frame.size.height/2
        logOutButton.layer.borderWidth = 1
    }
}
