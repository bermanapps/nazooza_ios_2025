//
//  Agent.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

public struct Agent: Codable {
  
    internal init(companyName: String? = nil, firstName: String? = nil, lastName: String? = nil, email: String? = nil, logo: String? = nil, address: String? = nil, facebookPage: String? = nil, instgramPage: String? = nil, twitterPage: String? = nil, cellPhoneNumber: String? = nil, landlineNumber: String? = nil, agentNumber: Double? = nil, numberOfDealsUploaded: Int? = nil, numberOfInterests: Int? = nil, dateLastUploadedDeal: Double? = nil, numberOfDealsUploadedToday: Double? = nil, agentRating: Int? = nil, superUser: Bool? = nil, activeSubscription: Bool? = nil) {
        self.companyName = companyName
        self.firstName = firstName
        self.lastName = lastName
        self.email = email
        self.logo = logo
        self.address = address
        self.facebookPage = facebookPage
        self.instgramPage = instgramPage
        self.twitterPage = twitterPage
        self.cellPhoneNumber = cellPhoneNumber
        self.landlineNumber = landlineNumber
        self.agentNumber = agentNumber
        self.numberOfDealsUploaded = numberOfDealsUploaded
        self.numberOfInterests = numberOfInterests
        self.dateLastUploadedDeal = dateLastUploadedDeal
        self.numberOfDealsUploadedToday = numberOfDealsUploadedToday
        self.agentRating = agentRating
        self.superUser = superUser
        self.activeSubscription = activeSubscription
    }
    
    
    var companyName: String?
    var firstName: String?
    var lastName: String?
    var email: String?
    var logo: String?
    var address: String?
    var facebookPage: String?
    var instgramPage: String?
    var twitterPage: String?
    var cellPhoneNumber: String?
    var landlineNumber: String?
            
    var agentNumber: Double?
    var numberOfDealsUploaded: Int?
    var numberOfInterests: Int?
    var dateLastUploadedDeal: Double?
    var numberOfDealsUploadedToday: Double?
    var agentRating: Int?
    
    var superUser: Bool?
    var activeSubscription: Bool?
        
    enum CodingKeys: String, CodingKey {
        case companyName
        case firstName
        case lastName
        case email
        case logo
        case address
        case facebookPage
        case instgramPage
        case twitterPage
        case cellPhoneNumber
        case landlineNumber
        case agentNumber
        case numberOfDealsUploaded
        case numberOfInterests
        case dateLastUploadedDeal
        case numberOfDealsUploadedToday
        case agentRating
        case superUser
        case activeSubscription
    }
    
}
