//
//  TopicSubscription.swift
//  Nazooza
//
//  Created by Reuven Berman on 11/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseMessaging

func subscribeToSpecificCountry(countryName: String){
    
    //    AmericanSamoaIsraelandroid
    
    let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
      
      let departureCountryNoSpaces = departureCountry!.replacingOccurrences(of: " ", with: "")
    
    var countryNameNoSpaces = countryName.replacingOccurrences(of: " ", with: "")
    
    if(countryNameNoSpaces=="ישראל"){
        countryNameNoSpaces = "Israel"
    }
    
    
    let topicToSubscribeTo = "\(departureCountryNoSpaces)\(countryNameNoSpaces)\(Constants.IOS)"
    
//    InstanceID.instanceID().instanceID { (result, _) in
//        if result != nil {
//            // Receive notifications from the "all" topic
//            Messaging.messaging().subscribe(toTopic: "all")
//        }
//    }
    
    if Messaging.messaging().fcmToken != nil {
        Messaging.messaging().subscribe(toTopic: topicToSubscribeTo)
        print("2124: Subscribed to topic: \(topicToSubscribeTo)")
    }
    
    UserDefaultsHelper.setData(value: topicToSubscribeTo, key: .currentTopicSubscribedTo)
    
}

func unsubscribeFromCurrentTopic(){
    
    let currentTopic = UserDefaultsHelper.getData(type: String.self, forKey: .currentTopicSubscribedTo) ?? "DEFAULT"
          
    print("2124: Unsubscribed to topic: \(currentTopic)")
    
    Messaging.messaging().unsubscribe(fromTopic: currentTopic)
    
}

func subscribeToAllNotifications(){
    
    // all_dealsIsraelios
    
    

    
    let departureCountry = UserDefaultsHelper.getData(type: String.self, forKey: .departureCountry)
    
    let departureCountryNoSpaces = departureCountry?.replacingOccurrences(of: " ", with: "")
    
    let topicToSubscribeTo = "\(Constants.ALL_DEALS)\(departureCountryNoSpaces ?? "Afghanistan")\(Constants.IOS)"
    
    if Messaging.messaging().fcmToken != nil {
           Messaging.messaging().subscribe(toTopic: topicToSubscribeTo)
           print("2124: Subscribed to topic: \(topicToSubscribeTo)")
       }
    
    UserDefaultsHelper.setData(value: topicToSubscribeTo, key: .currentTopicSubscribedTo)
    
}

func subscribeToTest(){
    
    Messaging.messaging().subscribe(toTopic: "testFlight") { error in
        print("2124: \(error.debugDescription)")
      print("2124: Subscribed to topic testFlight")
    }
    
//    if Messaging.messaging().fcmToken != nil {
//           Messaging.messaging().subscribe(toTopic: "test")
//           print("2124: Subscribed to topic: test")
//       }
    
}
