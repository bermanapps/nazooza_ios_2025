//
//  AgentMethods.swift - Hey there!
//  Nazooza
//
//  Created by Reuven Berman on 19/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import UIKit
import FirebaseAuth
import FirebaseFirestore

extension UIViewController{
    
    func sendVerificationMail() {
        let db = Firestore.firestore()
        if Auth.auth().currentUser != nil && !Auth.auth().currentUser!.isEmailVerified {
            Auth.auth().currentUser!.sendEmailVerification(completion: { (error) in
                print("2124: Email sent")
                self.emailVerificationSentDialog(callback: { (valueEntered: Bool) -> Void in
                    Auth.auth().currentUser?.reload(completion: { (error) in
                        if(Auth.auth().currentUser!.isEmailVerified) {
                            print("2124: Email successfully verified")
                            
                            readTotalNumberOfAgentsFromDb(db, callback: { (totalAgents: Int) -> Void in
                                
                                print("2124: Total agents from callback: \(totalAgents)")
                                
                                var newAgent = Agent()
                                
                                let newAgentNumber = totalAgents + 1
                                
                                // save agent number in pref
                                UserDefaultsHelper.setData(value: Double(newAgentNumber), key: .agentNumber)
                                
                                newAgent.email = Auth.auth().currentUser?.email
                                newAgent.agentNumber = Double(newAgentNumber)
                                
                                newAgent.activeSubscription = false
                                newAgent.address = ""
                                
                                newAgent.agentRating = 5
                                newAgent.cellPhoneNumber = ""
                                newAgent.companyName = ""
                                newAgent.dateLastUploadedDeal = 0
                                newAgent.facebookPage = ""
                                newAgent.firstName = ""
                                newAgent.instgramPage = ""
                                newAgent.landlineNumber = ""
                                newAgent.lastName = ""
                                newAgent.logo = ""
                                newAgent.numberOfDealsUploaded = 0
                                newAgent.numberOfDealsUploadedToday = 0
                                newAgent.numberOfInterests = 0
                                newAgent.superUser = false
                                newAgent.twitterPage = ""
                                
                                
                                uploadNewAgent(db, newAgent){ () -> Void in
                                    
                                    print("2124: uploadNewAgent Callback")
                                    incrementTotalNumbeOfAgents(db)
                                    
                                    
                                    let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                                    
                                    let agentHomeViewController = storyBoard.instantiateViewController(withIdentifier: "AgentHomePageViewController") as! UINavigationController
                                    
                                    agentHomeViewController.modalPresentationStyle = .fullScreen
                                    
                                    self.present(agentHomeViewController, animated:true, completion:nil)
                                }
                            })
                        }else{
                            print("2124: Email not verified")
                            self.basicDialog(titleRaw: "email_not_verified_try_log_in_again")
                        }
                    })
                })
            })
        }
    }
    
    func addNewAgent(user: User, agentCompletion: @escaping(Agent?) -> ()) {
        let db = Firestore.firestore()
        Auth.auth().currentUser?.reload( completion: { (error) in
            
            print("2124: Will add new agent")
              
            readTotalNumberOfAgentsFromDb(db, callback: { (totalAgents: Int) -> Void in
                
                print("2124: Total agents from callback: \(totalAgents)")
                
                var newAgent = Agent()
                
                let newAgentNumber = totalAgents + 1
                
                // save agent number in pref
                UserDefaultsHelper.setData(value: Double(newAgentNumber), key: .agentNumber)
                
                newAgent.email = Auth.auth().currentUser?.email
                newAgent.agentNumber = Double(newAgentNumber)
                
                newAgent.activeSubscription = false
                newAgent.address = ""
                
                newAgent.agentRating = 5
                newAgent.cellPhoneNumber = user.phoneNumber
                newAgent.companyName = ""
                newAgent.dateLastUploadedDeal = 0
                newAgent.facebookPage = ""
                newAgent.firstName = ""
                newAgent.instgramPage = ""
                newAgent.landlineNumber = ""
                newAgent.lastName = ""
                newAgent.logo = ""
                newAgent.numberOfDealsUploaded = 0
                newAgent.numberOfDealsUploadedToday = 0
                newAgent.numberOfInterests = 0
                newAgent.superUser = false
                newAgent.twitterPage = ""
                uploadNewAgent(db, newAgent) { () -> Void in
                    print("2124: uploadNewAgent Callback")
                    incrementTotalNumbeOfAgents(db)
                    agentCompletion(newAgent)
                }
            })
        })
    }
}


func displayAgentPassedLimitDialog() {
    let title =  NSLocalizedString("exceeded_upload_deals_limit", comment: "")
    let cancel = NSLocalizedString("cancel", comment: "")
    let alert = UIAlertController(title: title, message: nil, preferredStyle: .alert)
    alert.addAction(UIAlertAction(title: cancel, style: .cancel, handler: nil))
    UIApplication.shared.keyWindow?.rootViewController?.present(alert, animated: true, completion: nil)
}



