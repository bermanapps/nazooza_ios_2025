//
//  UserDefaultsHelper.swift
//  Nazooza
//
//  Created by Reuven Berman on 17/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

final class UserDefaultsHelper {
    
static func setData<T>(value: T, key: UserDefaultKeys) {
   let defaults = UserDefaults.standard
   defaults.set(value, forKey: key.rawValue)
}
    
static func getData<T>(type: T.Type, forKey: UserDefaultKeys) -> T? {
   let defaults = UserDefaults.standard
   let value = defaults.object(forKey: forKey.rawValue) as? T
   return value
}
    
static func removeData(key: UserDefaultKeys) {
   let defaults = UserDefaults.standard
   defaults.removeObject(forKey: key.rawValue)
}
    
}

enum UserDefaultKeys: String, CaseIterable {
    case departureCountry
    case isAdmin
    case pinCode
    case userAcceptedTermsBool
    case userDetailsUploaded
    case notificationsSetting
    case currentTopicSubscribedTo
    case agentEnteredDetails
    case agentNumber
    case cellPhoneNumber
}
