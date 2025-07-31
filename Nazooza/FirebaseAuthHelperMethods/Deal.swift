//
//  Deal.swift
//  Nazooza
//
//  Created by Reuven Berman on 19/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import FirebaseFirestore

public struct Deal: Codable {
    
    
    internal init(departureCountry: String? = nil, country: String? = nil, city: String? = nil, currency: String? = nil, area: String? = nil, phoneNumber: String? = nil, freeText: String? = nil, type: String? = nil, firstLineOfDeal: String? = nil, dealNumber: Double? = nil, priceForCouple: Double? = nil, numberOfPhoneCalls: Int? = nil, agentNumber: Double? = nil, saturdayFlights: Bool? = nil, composition: [String]? = nil, dayOfWeek: [String]? = nil, kosher: [String]? = nil, meals: [String]? = nil, waterAttraction: [String]? = nil, picturesUrls: [String]? = nil, picturesFilenames: [String]? = nil, months: [Bool]? = nil, timestamp: Timestamp? = nil, expiryTimestamp: Timestamp? = nil) {
        self.departureCountry = departureCountry
        self.country = country
        self.city = city
        self.currency = currency
        self.area = area
        self.phoneNumber = phoneNumber
        self.freeText = freeText
        self.type = type
        self.firstLineOfDeal = firstLineOfDeal
        self.dealNumber = dealNumber
        self.priceForCouple = priceForCouple
        self.numberOfPhoneCalls = numberOfPhoneCalls
        self.agentNumber = agentNumber
        self.saturdayFlights = saturdayFlights
        self.composition = composition
        self.dayOfWeek = dayOfWeek
        self.kosher = kosher
        self.meals = meals
        self.waterAttraction = waterAttraction
        self.picturesUrls = picturesUrls
        self.picturesFilenames = picturesFilenames
        self.months = months
        self.timestamp = timestamp
        self.expiryTimestamp = expiryTimestamp
    }
    
    
    var departureCountry: String?
    var country: String?
    var city: String?
    var currency: String?
    var area: String?
    var phoneNumber: String?
    var freeText: String?
    var type: String?
    var firstLineOfDeal: String?
            
    var dealNumber: Double?
    var priceForCouple: Double?
    var numberOfPhoneCalls: Int?
    var agentNumber: Double?
    
    var saturdayFlights: Bool?
    
    var composition: [String]?
    var dayOfWeek: [String]?
    var kosher: [String]?
    var meals: [String]?
    var waterAttraction: [String]?
    var picturesUrls: [String]?
    var picturesFilenames: [String]?
    
    var months: [Bool]?
    
    var timestamp: Timestamp?
    var expiryTimestamp: Timestamp?
    var platform: String?
    
    
    func priceWithoutDecimal()->Int{
        return Int(priceForCouple ?? 0)
    }

    
    func dealNumberInt()->Int{
    
        return Int(dealNumber!)
    
    }
    
    
    func dealHasPictures()->Bool{
       
        for url in picturesUrls! {
            if (url != ""){
             return true
            }
                   
       }
        return false
        
    }
        
    enum CodingKeys: String, CodingKey {
        case departureCountry
               case country
               case city
               case currency
               case area
               case phoneNumber
               case freeText
               case type
               case firstLineOfDeal

               case dealNumber
               case priceForCouple
               case numberOfPhoneCalls
               case agentNumber
               
               case saturdayFlights
               
               case composition
               case dayOfWeek
               case kosher
               case meals
               case waterAttraction
               case picturesUrls
               case picturesFilenames
               
               case months
               
               case timestamp
               case expiryTimestamp
               case platform
    }
    
}



