//
//  DatabaseConstants.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

struct DatabaseConstants {
           

    static let MAXIMUM_DEALS_CAN_UPLOAD_DAILY = 5
    
    static let DB_VALUES_COLLECTION = "values_collection"
    
    static let USERS_INFORMATION_REALTIME_DATABASE = "users_information"
        
    static let  DB_DEALS_COLLECTION: String = "deals_collection"

    static let  DB_DEALS_SUB_COLLECTION: String = "deals"

    static let DB_AGENTS_COLLECTION: String = "agents_collection"
    
    static let DB_UID_COLLECTION: String = "uid_collection"

    static let DB_FILTER_FIELD_DEAL_NUMBER: String = "dealNumber"
    
    static let DEALS_LIMIT = 15
    
 

    // db documents

    static let  DB_GLOBAL_VALUES_DOCUMENT: String = "global_values"


    // db fields

    static let  DB_PROFITS_FIELD: String = "profits"
    static let  DB_TOTAL_NUMBER_OF_DEALS_FIELD: String = "totalNumberOfDeals"
    static let  DB_NUMBER_OF_AGENTS_FIELD: String = "numberOfAgents"

    static let  DB_NUMBER_OF_PHONE_CALLS_FOR_DEAL: String = "numberOfPhoneCalls"
    static let  DB_AGENTS_NUMBER_OF_DEALS_UPLOADED: String = "numberOfDealsUploaded"
    static let  DB_AGENTS_NUMBER_OF_DEALS_UPLOADED_TODAY: String = "numberOfDealsUploadedToday"
    static let  DB_AGENT_NUMBER_OF_INTERESTS: String = "numberOfInterests"
    static let  DB_AGENT_NUMBER: String = "agentNumber"
    static let  DB_LOGO_URL: String = "logo"
    static let  DB_ACTIVE_SUBSCRIPTION: String = "activeSubscription"

    static let  DB_DATE_LAST_UPLOADED_DEAL: String = "dateLastUploadedDeal"

    
    // db filters
    static let   DB_FILTER_FAMILY: String = "family"
    static let  DB_FILTER_COUPLE: String = "couple"
    static let   DB_FILTER_ADULTS: String = "adults_only"
    static let  DB_FILTER_COUPLES_AND_FAMILY: String = "couples_and_families"

    static let  DB_FILTER_HOTEL: String = "hotel"
    static let  DB_FILTER_HOSTEL: String = "hostel"
    static let  DB_FILTER_KIBBUTZ: String = "kibbutz"
    static let  DB_FILTER_TZIMMER: String = "tzimmer"
    static let  DB_FILTER_VILLA: String = "villa"
    static let  DB_FILTER_APARTMENT: String = "apartment"
    static let  DB_FILTER_VILLAGE: String = "village"
    static let  DB_FILTER_CAMPING: String = "camping"
    static let  DB_FILTER_ORGANISED_TRIP_ABROAD: String = "organised_trip_abroad"
    static let  DB_FILTER_ORGANISED_TRIP_IN_ISRAEL: String = "organised_trip_israel"
    static let  DB_FILTER_ROOMS_TZIMMER_PER_HOUR: String = "rooms_tzimmer_per_hour"
    static let  DB_FILTER_SAILING: String = "sailing"

    static let  DB_FILTER_MIDWEEK: String = "midweek"
    static let  DB_FILTER_WEEKEND: String = "weekend"

    static let  DB_FILTER_CENTER: String = "center"
    static let  DB_FILTER_NORTH: String = "north"
    static let  DB_FILTER_SOUTH: String = "south"

    static let  DB_FILTER_KOSHER_PLACE: String = "kosher_place"
    static let  DB_FILTER_NEAR_CHABAD: String = "near_chabad"
    static let  DB_FILTER_NEAR_KOSHER_RESTAURANTS: String = "near_kosher_restaurants"

    static let  DB_FILTER_MEALS_ALL_INCLUDED: String = "meal_all_included"
    static let  DB_FILTER_ONLY_SLEEP: String = "sleep_only"
    static let  DB_FILTER_BREAKFAST: String = "breakfast"
    static let  DB_FILTER_HALF_PENSIONER: String = "half_pensioner"
    static let  DB_FILTER_FULL_PENSIONER: String = "full_pensioner"

    static let  DB_FILTER_WATERPARK: String = "waterpark"
    static let  DB_FILTER_BEACH: String = "beach"
    static let  DB_FILTER_POOL: String = "pool"
    static let  DB_FILTER_HEATED_POOL: String = "heated_pool"
    static let  DB_FILTER_JACUZZI: String = "jacuzzi"
    static let  DB_FILTER_SPA: String = "spa"


}
