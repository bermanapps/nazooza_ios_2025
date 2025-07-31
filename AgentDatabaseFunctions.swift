//
//  AgentDatabaseFunctions.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseFirestore
import FirebaseStorage

func readAgentDetailsFromDb(db: Firestore, phone: String, callback: @escaping ((Agent) )->Void, noDocCallback: @escaping () ->Void){
    print("2124: Requesting Agents phone \(phone) from db")
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION).document(phone)
    docRef.getDocument { (document, error) in
        // Construct a Result type to encapsulate deserialization errors or
        // successful deserialization. Note that if there is no error thrown
        // the value may still be `nil`, indicating a successful deserialization
        // of a value that does not exist.
        //
        // There are thus three cases to handle, which Swift lets us describe
        // nicely with built-in sum types:
        //
        //      Result
        //        /\
        //   Error  Optional<City>
        //               /\
        //            Nil  City
        let result = Result {
            try document?.data(as: Agent.self)
        }
        switch result {
        case .success(let agent):
            if let agent = agent {
                // A `Agent` value was successfully initialized from the DocumentSnapshot.
                print("Agent: \(agent)")
                callback(agent)
            } else {
                // A nil value was successfully initialized from the DocumentSnapshot,
                // or the DocumentSnapshot was nil.
                print("Document does not exist for phone =\(phone)")
                noDocCallback()
            }
        case .failure(let error):
            // A `Agent` value could not be initialized from the DocumentSnapshot.
            print("Error decoding city: \(error)")
        }
    }
}

func updateAgentLogoUrl(_ db: Firestore, _ email: String, _ url: String, callback: @escaping ( )->Void){
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .document(email)
    print("2124: Logo updated Doc ref: \(docRef.path)")
    docRef.updateData([
        DatabaseConstants.DB_LOGO_URL: url
    ]){(error:Error?) in
        if let error = error {
            print("Data could not be saved: \(error).")
        } else {
            print("Data saved successfully!")
            callback()
        }
    }
}

func uploadNewAgent(_ db: Firestore, _ newAgent: Agent, callback: @escaping ( )->Void){
    do {
        try db.collection(DatabaseConstants.DB_AGENTS_COLLECTION).document(newAgent.cellPhoneNumber!).setData(from: newAgent)
        print("2124: New agent uploaded. EMail: \(newAgent.cellPhoneNumber ?? "DEFAULT_EMAIL")")
        callback()
    } catch let error {
        print("Error writing city to Firestore: \(error)")
    }
}

func incrementTotalNumbeOfAgents(_ db: Firestore) {
    let docRef = db.collection(DatabaseConstants.DB_VALUES_COLLECTION)
        .document(DatabaseConstants.DB_GLOBAL_VALUES_DOCUMENT)
    print("2124: incrementAgentsTotalInterests Doc ref: \(docRef.path)")
    docRef.updateData([
        DatabaseConstants.DB_NUMBER_OF_AGENTS_FIELD: FieldValue.increment(Int64(1))
    ])
    print("2124: Agent total interests calls incremented")
}

func incrementNumberOfDeals(_ db: Firestore){
    let docRef = db.collection(DatabaseConstants.DB_VALUES_COLLECTION)
        .document(DatabaseConstants.DB_GLOBAL_VALUES_DOCUMENT)
    print("2124: incrementAgentsTotalDeals Doc ref: \(docRef.path)")
    docRef.updateData([
        DatabaseConstants.DB_TOTAL_NUMBER_OF_DEALS_FIELD: FieldValue.increment(Int64(1))
    ])
    print("2124: Agent total interests calls incremented")
}

func setDateLastUpdatedDeal(_ db: Firestore, agentEmail: String, dayOfYear: Int){
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .document(agentEmail)
    print("2124: Agent Doc ref: \(docRef.path)")
    docRef.updateData([
        DatabaseConstants.DB_DATE_LAST_UPLOADED_DEAL: dayOfYear,
        DatabaseConstants.DB_AGENTS_NUMBER_OF_DEALS_UPLOADED_TODAY: FieldValue.increment(Int64(1)),
        DatabaseConstants.DB_AGENTS_NUMBER_OF_DEALS_UPLOADED: FieldValue.increment(Int64(1))
    ])
    print("2124: Agent total interests calls incremented")
}

func readTotalNumberOfAgentsFromDb(_ db: Firestore, callback: @escaping ((Int) )->Void){
    let docRef = db.collection(DatabaseConstants.DB_VALUES_COLLECTION).document(DatabaseConstants.DB_GLOBAL_VALUES_DOCUMENT)
    docRef.getDocument { (document, error) in
        if let document = document, document.exists {
            let dataDescription = document.data().map(String.init(describing:)) ?? "nil"
            print("2124: Document data: \(dataDescription)")
            let numberOfAgents = document.get(DatabaseConstants.DB_NUMBER_OF_AGENTS_FIELD) as! Int
            print("2124: Document data numberOfAgents: \(numberOfAgents)")
            callback(numberOfAgents)
        } else {
            print("2124: Document does not exist")
        }
    }
}

func updateAgentDetails(_ db: Firestore, _ phone: String, _ updatedAgent: Agent, callback: @escaping ( )->Void){
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .document(phone)
    print("2124: Logo updated Doc ref: \(docRef.path)")
    docRef.updateData([
        "companyName": updatedAgent.companyName as Any,
        "firstName": updatedAgent.firstName,
        "lastName": updatedAgent.lastName,
        "address": updatedAgent.address,
        "facebookPage": updatedAgent.facebookPage,
        "instgramPage": updatedAgent.instgramPage,
        "twitterPage": updatedAgent.twitterPage,
        "cellPhoneNumber": updatedAgent.cellPhoneNumber,
        "landlineNumber": updatedAgent.landlineNumber
    ]){(error:Error?) in
        if let error = error {
            print("Data could not be saved: \(error).")
        } else {
            print("Data saved successfully!")
            callback()
        }
    }
}

func canAgentUploadDeal(_ db: Firestore, _ phone: String, callback: @escaping ((Int) )->Void){
    readAgentDetailsFromDb(db: db, phone: phone, callback: { (currentAgent: Agent) -> Void in
        currentAgentHasActiveSubscription(callback: { (activeSubscription: Bool) -> Void in
            if(activeSubscription){
                print("2124: Agent has active subscription")
                if(agentNotExceededLimit(currentAgent, db)){
                    callback(0)
                    return
                }else{
                    // exceeded limit
                    callback(1)
                }
            }else{
                print("2124: Agent has no active subscription")
                if(currentAgent.superUser!){
                    print("2124: Agent is super user")
                    if(agentNotExceededLimit(currentAgent, db)){
                        callback(0)
                        return
                    }else{
                        // exceeded limit
                        callback(1)
                    }
                } else {
                    print("2124: Agent not super user and no valid subscription")
                    callback(2)
                    return
                }
            }
        })
    }, noDocCallback: {() ->Void in
        print("2124: noDocCallback agent error")
    })
}

func agentNotExceededLimit(_ agent: Agent, _ db: Firestore)->Bool{
    
    let currentDay = Date().dayOfYear
    
    let dateLastUploadedDeal = Int(agent.dateLastUploadedDeal ?? 0)
    
    let numberOfDealsUploadedToday = Int(agent.numberOfDealsUploadedToday ?? 0)
    
    print("2124: currentDay: \(currentDay). dateLastUploadedDeal: \(dateLastUploadedDeal). numberDealsLastUploaded: \(numberOfDealsUploadedToday)")
        
    if (currentDay == dateLastUploadedDeal){
        // Same day
        if(numberOfDealsUploadedToday < DatabaseConstants.MAXIMUM_DEALS_CAN_UPLOAD_DAILY){
            print("2124: Agent not exceeded limit")
            return true
        }else{
            // exceeded limit for today
            print("2124: Agent exceeded limit for today")
            
            
            return false
            
        }
        
    }else{
        // Not same day
        print("2124: Agent not exceeded limit its a new day!")
        
        clearNumberOfDealsUploadToday(db, agent.cellPhoneNumber!)
        
        
        return true
        
        
    }
    
}

func clearNumberOfDealsUploadToday(_ db: Firestore, _ email: String){
    
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
           .document(email)
               
       
       docRef.updateData([
           
           "numberOfDealsUploadedToday": 0
                    
           
       ]){(error:Error?) in
           if let error = error {
               print("Data could not be saved: \(error).")
           } else {
               print("2124: Number of deals uploaded today reset to 0")
               
           }
       }

    
}



func uploadImage(image: UIImage, filename: String, folderName: String, compressionQuality: CGFloat, callback: @escaping ((String) )->Void){
    
    guard let imageData: Data = image.jpegData(compressionQuality: compressionQuality) else {
        return
    }
    
    
    let storageRef = Storage.storage().reference().child(folderName).child(filename)
    
    
    print("2124: storageRef: \(storageRef)")
    
    let metaDataConfig = StorageMetadata()
    metaDataConfig.contentType = "image/jpeg"
    
    
    storageRef.putData(imageData, metadata: metaDataConfig){ (metaData, error) in
        if let error = error {
            print("2124: \(error.localizedDescription)")
            
            return
        }
        
        storageRef.downloadURL(completion: { (url: URL?, error: Error?) in
            print("2124: url absolute \(url?.absoluteString ?? "default_url")") // <- Download URL
            
            let downloadURL = NSURL(string: url!.absoluteString )!
            
            callback(downloadURL.absoluteString!)
            
            
            
        })
    }
}



func uploadNewDeal(_ db: Firestore, _ newDeal: Deal, callback: @escaping ( )->Void){
    do {
        try db.collection(DatabaseConstants.DB_DEALS_COLLECTION).document(newDeal.departureCountry!).collection(DatabaseConstants.DB_DEALS_SUB_COLLECTION).document(newDeal.dealNumber!.removePointZero()).setData(from: newDeal)
        print("2124: New deal uploaded. Deal number: \(newDeal.dealNumber?.removePointZero() ?? "DEFAULT_EMAIL")")
        callback()
    } catch let error {
        print("Error writing city to Firestore: \(error)")
    }
}

func updateAgentSubscriptionInDb(_ db: Firestore, _ email: String, activeSubscription: Bool){
           
    
    let docRef = db.collection(DatabaseConstants.DB_AGENTS_COLLECTION)
        .document(email)
    
    
    print("2124: Agent Doc ref: \(docRef.path)")
    
    docRef.updateData([
        DatabaseConstants.DB_ACTIVE_SUBSCRIPTION: activeSubscription,
     
    ])
    
    print("2124: Agent total interests calls incremented")
    
    
    
    
}
