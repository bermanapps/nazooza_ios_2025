//
//  ReadDatabaseFunctions.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/04/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseFirestore
import FirebaseAuth
import FirebaseFirestoreSwift


func getAllAgents(db: Firestore, callback: @escaping ([Agent])->Void){
    
    print("2124: Requesting all agents from db")
    
    db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .getDocuments() { (querySnapshot, err) in
            if let err = err {
                print("Error getting documents: \(err)")
            } else {
                
                var agentsArray = [Agent]()
                
                for document in querySnapshot!.documents {
                    
                    
                    let result = Result {
                        try document.data(as: Agent.self)
                    }
                    switch result {
                    case .success(let agent):
                        agentsArray.append(agent)
                    case .failure(let error):
                        // A `City` value could not be initialized from the DocumentSnapshot.
                        print("Error decoding city: \(error)")
                    }
                    
                    
                }// end of docuemnt loop
                
                print("2124: ReadDatabaseFunctions: Retrieved \(agentsArray.count) agents from db")
                callback(agentsArray)
                
            }
    }
    
    
    
    
}


func readTotalProfitsFromDb(db: Firestore, noUidCallback: @escaping ()->Void, callback: @escaping ((Int, Int) )->Void){
    
    print("2124: Requesting profits from db")
    
    print ("2124.AuthFirebaseHelper: Uid: \(Auth.auth().currentUser!.uid)")
    
    let docRef = db.collection(DatabaseConstants.DB_VALUES_COLLECTION).document(DatabaseConstants.DB_GLOBAL_VALUES_DOCUMENT)
    
    docRef.getDocument { (document, error) in
        if let document = document, document.exists {
            let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
            
            let totalProfits: Int = document.get(DatabaseConstants.DB_PROFITS_FIELD) as! Int
            let totalDeals: Int = document.get(DatabaseConstants.DB_TOTAL_NUMBER_OF_DEALS_FIELD) as! Int
            
            print("2124:ReadDatabaseFunctions. Document data: \(dataDescription)")
            //            print("2124:ReadDatabaseFunctions. Profits \(totalProfits)")
            //            print("2124:ReadDatabaseFunctions. Deals \(totalDeals)")
            callback((totalProfits, totalDeals))
            
            
        } else {
            print("2124:ReadDatabaseFunctions. Document does not exist. Error \(error.debugDescription)")
            
            if(error.debugDescription.contains("Missing or insufficient permissions.")){
                print("2124: No UID in database")
                
                noUidCallback()
                
                
            }
            
            
        }
    }
    
    
    
}


// Deals

func getAllDeals(db: Firestore, callback: @escaping ([Deal])->Void, noDepartureCountry: @escaping (Bool)->Void){
    
    print("2124: Requesting all deals from db")
    
    //    db.collection(DB_DEALS_COLLECTION).document(departureCountry).collection(DB_DEALS_SUB_COLLECTION)
    
    let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
    
    print("2124: departureCountry for request \(departureCountry)")
    
    if(departureCountry==nil || departureCountry==""){
        print("2124: Departure country is nil or blank")
        noDepartureCountry(true)
        
        
        return
    }
    
    //    query = query.orderBy(FILTER_FIELD_DEAL_NUMBER, Query.Direction.DESCENDING)
    let dealsRef = db.collection(DatabaseConstants.DB_DEALS_COLLECTION).document(departureCountry!).collection(DatabaseConstants.DB_DEALS_SUB_COLLECTION)
        .order(by: DatabaseConstants.DB_FILTER_FIELD_DEAL_NUMBER, descending: true)
        .limit(to: DatabaseConstants.DEALS_LIMIT)
    
    
    dealsRef.getDocuments() { (querySnapshot, err) in
        if let err = err {
            print("Error getting documents: \(err)")
        } else {
            
            var dealsArray = [Deal]()
            
            for document in querySnapshot!.documents {
                
                
                let result = Result {
                    try document.data(as: Deal.self)
                }
                switch result {
                case .success(let deal):
                       dealsArray.append(deal)
                   case .failure(let error):
                       print("Error decoding deal: \(error)")
                   }
                
                
            }// end of docuemnt loop
            
            print("2124: ReadDatabaseFunctions: Retrieved \(dealsArray.count) deals from db")
            callback(dealsArray)
            
        }
    }
    
    
    
    
}



func fetchNextBunchOfDeals(db: Firestore, _ lastDealNumber: Int, callback: @escaping ([Deal])->Void){
    
    print("2124: Requesting next bunch of deals from db. Starting from deal: \(lastDealNumber-1)")
    
    //    db.collection(DB_DEALS_COLLECTION).document(departureCountry).collection(DB_DEALS_SUB_COLLECTION)
    
    let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
    
    if(departureCountry==nil){
        print("2124: Departure country is nil")
        
        return
    }
    
    //    query = query.orderBy(FILTER_FIELD_DEAL_NUMBER, Query.Direction.DESCENDING)
    let dealsRef = db.collection(DatabaseConstants.DB_DEALS_COLLECTION).document(departureCountry!).collection(DatabaseConstants.DB_DEALS_SUB_COLLECTION)
        .order(by: DatabaseConstants.DB_FILTER_FIELD_DEAL_NUMBER, descending: true)
        .limit(to: DatabaseConstants.DEALS_LIMIT)
        .start(at: [lastDealNumber-1])
    
    dealsRef.getDocuments() { (querySnapshot, err) in
        if let err = err {
            print("Error getting documents: \(err)")
        } else {
            
            var dealsArray = [Deal]()
            
            for document in querySnapshot!.documents {
                
      
                
                let result = Result {
                    try document.data(as: Deal.self)
                }
                switch result {
                case .success(let deal):
                    dealsArray.append(deal)
                case .failure(let error):
                    // A `City` value could not be initialized from the DocumentSnapshot.
                    print("Error decoding city: \(error)")
                }
                
                
            }// end of docuemnt loop
            
            print("2124: ReadDatabaseFunctions: Retrieved \(dealsArray.count) deals from db")
            callback(dealsArray)
            
        }
    }
    
    
    
    
}
