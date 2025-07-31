//
//  GetDealsViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit
import FirebaseFirestore

class GetDealsViewController: UIViewController {
    @IBOutlet weak var loadingDealsLabel: UILabel!
    var db = Firestore.firestore()
    
    var totalProfits = ""
    var totalDeals = 0
    var agentsArray = [Agent]()
    var dealsArray = [Deal]()
    var dealsArrayToDisplay = [Deal]()
    
    var profitsCollected = false
    var agentsCollected = false
    var dealsCollected = false

    override func viewDidLoad() {
        super.viewDidLoad()
        print("2124: View did load!")
        loadingDealsLabel.text = NSLocalizedString("loading_deals", comment: "")
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        print("2124: View did appear!")
        
        let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
        
        if(departureCountry==nil){
            
            print("2124: Departure country is nil")
            
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            
            let departureCountryViewController = storyBoard.instantiateViewController(withIdentifier: "DepartureCountryViewController") as! DepartureCountryViewController
            
            departureCountryViewController.modalPresentationStyle = .fullScreen
            
            self.present(departureCountryViewController, animated:true, completion:nil)
            
        } else {
            loadDealsFromDb()
        }
    }

    func attemptReload(){
        if(self.profitsCollected && self.agentsCollected && self.dealsCollected){
            
            print("2124: Returned from db \(dealsArray.count)")
            
            let filteredDealsList: [Deal] = filterDeals(dealsArray)
            
            print("2124: Filters list returned size: \(filteredDealsList.count)")
            
            
            
            let storyBoard: UIStoryboard = UIStoryboard(name: "Main", bundle: nil)
            let newViewController = storyBoard.instantiateViewController(withIdentifier: "TabBarMainController") as! TabBarMainViewController
            newViewController.modalPresentationStyle = .fullScreen
            
            
            newViewController.totalProfits = totalProfits
            newViewController.totalDeals = totalDeals
            newViewController.agentsArray = agentsArray
            newViewController.dealsArray = filteredDealsList
            
            if(!dealsArray.isEmpty){
                newViewController.lastDealNumberOfDownloadedDeals = dealsArray.last?.dealNumberInt() as! Int
                
            }
            
            
            self.present(newViewController, animated: true, completion: nil)
            
            
            
            
            
            
            
        }
        
    }
    
    func loadDealsFromDb(){
        
        readTotalProfitsFromDb(db: db, noUidCallback: {() -> Void in
            
            print("2124: No UID Callback")
            
            uploadUsersUid (callback: { (successfulUpload: Bool) -> Void in
                          
                          print("2124:callback uid uploaded")
                          // success
                      })
            
            let title =  NSLocalizedString("connection_failed", comment: "")
                   let message =  NSLocalizedString("", comment: "")
                   let retry = NSLocalizedString("retry", comment: "")
                   let cancel = NSLocalizedString("cancel", comment: "")
                           
                   let alert = UIAlertController(title: title, message: message, preferredStyle: UIAlertController.Style.alert)
                   
                   
                   alert.addAction(UIAlertAction(title: retry, style: UIAlertAction.Style.default, handler: { action in
                       
                       print("2124: Retry uploading UID again")
                    
                    self.loadDealsFromDb()
                       
                   }))
                   
                   
                   alert.addAction(UIAlertAction(title: cancel, style: UIAlertAction.Style.cancel, handler: nil))
                   
                   // show the alert
                   self.present(alert, animated: true, completion: nil)
            
            
            
            
        }, callback: {(arg0) -> Void in
            
            let (profits, deals) = arg0
            
            print("Callback Proftis: \(profits), Deals: \(deals)")
            
            let currencySymbol = NSLocalizedString("shekel_short", comment: "")
            
            self.totalProfits = "\(profits.withCommas()) \(currencySymbol)"
            self.totalDeals = deals
            
            self.profitsCollected = true
            self.attemptReload()
            
            
            
        })
        
        getAllAgents(db: db, callback: { (agentsArray: [Agent]) -> Void in
            
            print("2124: callback agents count: \(agentsArray.count)")
            self.agentsArray.append(contentsOf: agentsArray)
            self.agentsCollected = true
            self.attemptReload()
            
        })
        
        getAllDeals(db: db, callback: { (dealsArray: [Deal]) -> Void in
            print("2124: callback deals count: \(dealsArray.count)")
            self.dealsArrayToDisplay.append(contentsOf: dealsArray)
            self.dealsArray.append(contentsOf: dealsArray)
            self.dealsCollected = true
            self.attemptReload()
        }, noDepartureCountry: {(noDepartureCountry: Bool) -> Void in
            print("2124: Callback no departure country")
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            let departureCountryViewController = storyBoard.instantiateViewController(withIdentifier: "DepartureCountryViewController") as! DepartureCountryViewController
            departureCountryViewController.modalPresentationStyle = .fullScreen
            self.present(departureCountryViewController, animated:true, completion:nil)
        })
    }
}
