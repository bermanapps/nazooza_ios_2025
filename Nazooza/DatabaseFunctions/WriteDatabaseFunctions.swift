//
//  WriteDatabaseFunctions.swift
//  Nazooza
//
//  Created by Reuven Berman on 09/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseFirestore

func addToTotalProfits(_ db: Firestore, _ priceForCouple: Double){
    
    print("2124: Updating profits in db")
    
        let docRef = db.collection(DatabaseConstants.DB_VALUES_COLLECTION).document(DatabaseConstants.DB_GLOBAL_VALUES_DOCUMENT)
       
   
    docRef.updateData([
        DatabaseConstants.DB_PROFITS_FIELD: FieldValue.increment(Int64(priceForCouple))
    ])
    
   
    
}

func incrementCurrentDealsInterests(_ db: Firestore, _ currentDeal: Deal){
    
     
     let docRef = db.collection(DatabaseConstants.DB_DEALS_COLLECTION)
            .document(currentDeal.departureCountry!)
            .collection(DatabaseConstants.DB_DEALS_SUB_COLLECTION)
        .document("\(currentDeal.dealNumber!.removeZerosFromEnd())")
       
    print("2124: Doc ref: \(docRef.path)")
   
    docRef.updateData([
        DatabaseConstants.DB_NUMBER_OF_PHONE_CALLS_FOR_DEAL: FieldValue.increment(Int64(1))
    ])
    
   print("2124: Current deals interests incremented")
    
}

func incrementAgentsTotalInterests(_ db: Firestore, _ currentAgentEmail: String){
      
     
     let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .document(currentAgentEmail)
       
       
    print("2124: incrementAgentsTotalInterests Doc ref: \(docRef.path)")
   
    docRef.updateData([
        DatabaseConstants.DB_AGENT_NUMBER_OF_INTERESTS: FieldValue.increment(Int64(1))
    ])
    
   print("2124: Agent total interests calls incremented")
    
}
