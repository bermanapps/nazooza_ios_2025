//
//  IAPPurchaseMethods.swift
//  InAppPurchasesSubscription
//
//  Created by Reuven Berman on 01/07/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import SwiftyStoreKit
import UIKit

let PRODUCT_ID = "nazooza_full_monthly_subscription"
  
let SHARED_SECRET = "53a29bb3656140bcbc5b88afb70cf6d3"

let isSandbox = false
func checkWithAppleIfValidSubsciption(validSubscription: @escaping (Bool)->Void) {
    
    let appleValidator = AppleReceiptValidator(service: isSandbox ? .sandbox : .production, sharedSecret: SHARED_SECRET)
            SwiftyStoreKit.verifyReceipt(using: appleValidator) { result in
                switch result {
                case .success(let receipt):
                    let productId = PRODUCT_ID
                    // Verify the purchase of a Subscription
                    let purchaseResult = SwiftyStoreKit.verifySubscription(
                        ofType: .autoRenewable, // or .nonRenewing (see below)
                        productId: productId,
                        inReceipt: receipt)
                        
                    switch purchaseResult {
                    case .purchased(let expiryDate, let items):
                        print("2124: \(productId) is valid until \(expiryDate)")
                        validSubscription(true)
                        
                    case .expired(let expiryDate, let items):
                        print("2124: \(productId) HAS expired!! Since \(expiryDate)")
                        validSubscription(false)
    
                    case .notPurchased:
                        print("2124: The user has never purchased \(productId)")
                        validSubscription(false)
                    }
            case .error(let error):
                    print("2124: Receipt verification failed: \(error)")
                }
            }
}


func subscribeUser(successfullySubscribed: @escaping (Bool) -> Void) {

    SwiftyStoreKit.purchaseProduct(PRODUCT_ID, quantity: 1, atomically: true, simulatesAskToBuyInSandbox: isSandbox) { result in
             
              print("2124: \(result)")
              
              switch result {
                  
                  
              case .success(let purchase):
                  
                  print("2124: Purchase Success: \(purchase.productId)")
                  
                successfullySubscribed(true)
                  
                  
              case .error(let error):
                  switch error.code {
                  case .unknown: print("2124: Unknown error. Please contact support")
                  case .clientInvalid: print("2124: Not allowed to make the payment")
                  case .paymentCancelled: break
                  case .paymentInvalid: print("2124: The purchase identifier was invalid")
                  case .paymentNotAllowed: print("2124: The device is not allowed to make the payment")
                  case .storeProductNotAvailable: print("2124: The product is not available in the current storefront")
                  case .cloudServicePermissionDenied: print("2124: Access to cloud service information is not allowed")
                  case .cloudServiceNetworkConnectionFailed: print("2124: Could not connect to the network")
                  case .cloudServiceRevoked: print("2124: User has revoked permission to use this cloud service")
                  default: print((error as NSError).localizedDescription)
                    
         
                    
                  }
              }
          }
          

}
