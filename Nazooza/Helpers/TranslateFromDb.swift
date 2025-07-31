//
//  TranslateFromDb.swift
//  Nazooza
//
//  Created by Reuven Berman on 24/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation


func displayWordCorrectlyFromDb(_ dbWord: String)->String{
    
    switch (dbWord){
        
    case DatabaseConstants.DB_FILTER_HOTEL: return NSLocalizedString("hotel", comment: "")
    case DatabaseConstants.DB_FILTER_HOSTEL: return NSLocalizedString("hostel", comment: "")
    case DatabaseConstants.DB_FILTER_KIBBUTZ: return NSLocalizedString("kibbutz", comment: "")
    case DatabaseConstants.DB_FILTER_TZIMMER: return NSLocalizedString("tzimmer", comment: "")
    case DatabaseConstants.DB_FILTER_VILLA: return NSLocalizedString("villa", comment: "")
    case DatabaseConstants.DB_FILTER_APARTMENT: return NSLocalizedString("apartment", comment: "")
    case DatabaseConstants.DB_FILTER_VILLAGE: return NSLocalizedString("village", comment: "")
    case DatabaseConstants.DB_FILTER_CAMPING: return NSLocalizedString("camping", comment: "")
    case DatabaseConstants.DB_FILTER_ORGANISED_TRIP_ABROAD: return NSLocalizedString("organised_trip_abroad", comment: "")
    case DatabaseConstants.DB_FILTER_ORGANISED_TRIP_IN_ISRAEL: return NSLocalizedString("organised_trip_israel", comment: "")
    case DatabaseConstants.DB_FILTER_ROOMS_TZIMMER_PER_HOUR: return NSLocalizedString("rooms_tzimmer_per_hour", comment: "")
    case DatabaseConstants.DB_FILTER_SAILING: return NSLocalizedString("sailing", comment: "")
        
        
        
    case DatabaseConstants.DB_FILTER_MEALS_ALL_INCLUDED: return NSLocalizedString("meal_all_included", comment: "")
    case DatabaseConstants.DB_FILTER_ONLY_SLEEP: return NSLocalizedString("sleep_only", comment: "")
    case DatabaseConstants.DB_FILTER_BREAKFAST: return NSLocalizedString("breakfast", comment: "")
    case DatabaseConstants.DB_FILTER_HALF_PENSIONER: return NSLocalizedString("half_pensioner", comment: "")
    case DatabaseConstants.DB_FILTER_FULL_PENSIONER: return NSLocalizedString("full_pensioner", comment: "")
        
        
    case DatabaseConstants.DB_FILTER_FAMILY: return NSLocalizedString("family", comment: "")
    case DatabaseConstants.DB_FILTER_COUPLE: return NSLocalizedString("couple", comment: "")
    case DatabaseConstants.DB_FILTER_ADULTS: return NSLocalizedString("adults_only", comment: "")
    case DatabaseConstants.DB_FILTER_COUPLES_AND_FAMILY: return NSLocalizedString("couples_and_families", comment: "")
        
        
        
    case DatabaseConstants.DB_FILTER_MIDWEEK: return NSLocalizedString("midweek", comment: "")
    case DatabaseConstants.DB_FILTER_WEEKEND: return NSLocalizedString("weekend", comment: "")
        
    case DatabaseConstants.DB_FILTER_WATERPARK: return NSLocalizedString("waterpark", comment: "")
    case DatabaseConstants.DB_FILTER_BEACH: return NSLocalizedString("beach", comment: "")
    case DatabaseConstants.DB_FILTER_POOL: return NSLocalizedString("pool", comment: "")
    case DatabaseConstants.DB_FILTER_HEATED_POOL: return NSLocalizedString("heated_pool", comment: "")
    case DatabaseConstants.DB_FILTER_JACUZZI: return NSLocalizedString("jacuzzi", comment: "")
    case DatabaseConstants.DB_FILTER_SPA: return NSLocalizedString("spa", comment: "")
        
    case DatabaseConstants.DB_FILTER_KOSHER_PLACE: return NSLocalizedString("kosher_place", comment: "")
    case DatabaseConstants.DB_FILTER_NEAR_CHABAD: return NSLocalizedString("near_chabad", comment: "")
    case DatabaseConstants.DB_FILTER_NEAR_KOSHER_RESTAURANTS: return NSLocalizedString("near_kosher_restaurants", comment: "")
        
        
    default:
        print("2124: Nothing returned to translate")
        return "Default"
    }
    
    
    
    
    
}
