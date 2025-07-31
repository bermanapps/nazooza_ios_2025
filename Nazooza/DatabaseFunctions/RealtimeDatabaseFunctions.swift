//
//  RealtimeDatabaseFunctions.swift
//  Nazooza
//
//  Created by Reuven Berman on 10/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseDatabase


func uploadDetailsToRealtimeDb(name: String, email: String, phoneNumber: String){
      
    print("2124: sendEmailToRealtimeDb called")
      
    
    var ref: DatabaseReference!

    ref = Database.database().reference()
    
  
    ref.child(DatabaseConstants.USERS_INFORMATION_REALTIME_DATABASE).child(name).setValue(["username": name, "email": email, "phoneNumber": phoneNumber])
        
//    boolValue = UserDefaults.standard.bool(forKey: "userDetailsUploaded")
      
    UserDefaultsHelper.setData(value: true, key: .userDetailsUploaded)
    
}


