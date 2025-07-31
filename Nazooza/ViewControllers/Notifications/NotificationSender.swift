//
//  NotificationSender.swift
//  Nazooza
//
//  Created by Reuven Berman on 22/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

func sendNotificationsToUsers(deal: Deal){
    
    var dealDepartureCountryNoSpaces = deal.departureCountry!.replacingOccurrences(of: " ", with: "")
    var dealCountryNoSpaces = deal.country!.replacingOccurrences(of: " ", with: "")
    
    if(dealDepartureCountryNoSpaces=="ישראל"){
        dealDepartureCountryNoSpaces = "Israel"
    }
    
    if(dealCountryNoSpaces=="ישראל"){
        dealCountryNoSpaces = "Israel"
    }
    
    // Android example: all_dealsIsraelandroid
//    all_dealsAustraliaandroid
//    all_dealsAustraliaandroid
    
    let topics = "/topics/"
    
    let allDealsAndroid = "\(topics)\(Constants.ALL_DEALS_TOPIC)\(dealDepartureCountryNoSpaces)android"
    let countryOnlyAndroid = "\(topics)\(dealDepartureCountryNoSpaces)\(dealCountryNoSpaces)android"
  
    let allDealsIos = "\(topics)\(Constants.ALL_DEALS_TOPIC)\(dealDepartureCountryNoSpaces)ios"
    let countryOnlyios = "\(topics)\(dealDepartureCountryNoSpaces)\(dealCountryNoSpaces)ios"
    
    print("2124: Android: \(allDealsAndroid)")
    print("2124: ios: \(allDealsIos)")
    
    let parametersAndroidAllDeals = ["to": allDealsAndroid,
                             "priority": "high",
                             "data": ["title":deal.country,
                                      "body":deal.freeText,
        ]] as [String : Any]
    
 let parametersAndroidCountryOnly = ["to": countryOnlyAndroid,
                            "priority": "high",
                            "data": ["title":deal.country,
                                     "body":deal.freeText,
       ]] as [String : Any]
   
    
    
    
    let parametersIOSAllDeals = ["to": allDealsIos,
                                 "priority": "high",
                                 "notification": ["body":deal.freeText,
                                                  "title":deal.country,
                                                  "sound":"default",
        ]] as [String : Any]
    
    let parametersIOSCountryOnly = ["to": countryOnlyios,
                                    "priority": "high",
                                    "notification": ["body":deal.freeText,
                                                     "title":deal.country,
                                                     "sound":"default",
        ]] as [String : Any]
    
    makeAndSendCloudRequest(parameters: parametersAndroidAllDeals)
    makeAndSendCloudRequest(parameters: parametersAndroidCountryOnly)
    makeAndSendCloudRequest(parameters: parametersIOSAllDeals)
    makeAndSendCloudRequest(parameters: parametersIOSCountryOnly)
    
}

func makeAndSendCloudRequest(parameters: [String : Any] ){
    
    // create the request
    let url = URL(string: "https://fcm.googleapis.com/fcm/send")
    let request = NSMutableURLRequest(url: url!)
    request.httpMethod = "POST"
    request.setValue("key=AAAAGi_H4Kg:APA91bFMdVVOTtA8XCfPNekLKyAx61eb7X8uzOM2hmOhKidzqvmB3JkOtbPkr5OLuvHI6co_t_XHQjfDH7EpjvaqChuIZyzpuwRfEyn_CpkW3PqWLCyFBioK9-iBymAypvo2DUJcKsDC", forHTTPHeaderField: "authorization")
    request.setValue("application/json", forHTTPHeaderField: "Content-Type")
    
    do {
        request.httpBody = try JSONSerialization.data(withJSONObject: parameters, options: .prettyPrinted) // pass dictionary to nsdata object and set it as request body
    } catch let error {
        print(error.localizedDescription)
    }
    let config = URLSessionConfiguration.default
    let session = URLSession(configuration: config)
    let dataTask = session.dataTask(with: request as URLRequest) { data,response,error in
        let httpResponse = response as? HTTPURLResponse
        if (error != nil) {
            print(error!)
        } else {
            print(httpResponse!)
        }
        guard let responseData = data else {
            print("Error: did not receive data")
            return
        }
        do {
            guard let responseDictionary = try JSONSerialization.jsonObject(with: responseData, options: [])
                as? [String: Any] else {
                    print("error trying to convert data to JSON")
                    return
            }
            print("The responseDictionary is: " + responseDictionary.description)
        } catch  {
            print("error trying to convert data to JSON")
            return
        }
        DispatchQueue.main.async {
            //Update your UI here
        }
    }
    dataTask.resume()
    
}
