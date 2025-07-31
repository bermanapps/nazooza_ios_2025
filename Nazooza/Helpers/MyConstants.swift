//
//  MyConstants.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/04/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

struct Constants {
            
static let  ANDROID_URL: String = "https://play.google.com/store/apps/details?id=il.co.nazooza"
static let  IOS_URL: String = "https://apps.apple.com/us/app/נזוזה-nazooza/id1525267975"

// notifications
static let  ALL_DEALS: String = "all_deals"
 static let  IOS: String = "ios"
    
    
    // filter words for deals:

static let  FILTER_FIELD_COUNTRY: String = "country"
static let FILTER_FIELD_TIMESTAMP: String = "timestamp"
static let FILTER_FIELD_CITY: String = "city"
static let FILTER_FIELD_PRICE_FOR_COUPLE: String = "priceForCouple"
static let FILTER_FIELD_FREE_TEXT: String = "freeText"
static let FILTER_FIELD_COMPOSITION: String = "composition"
static let FILTER_FIELD_MONTHS: String = "months"
static let FILTER_FIELD_TYPE: String = "type"
static let FILTER_FIELD_DAY_OF_WEEK: String = "dayOfWeek"
static let FILTER_FIELD_KOSHER: String = "kosher"

static let FILTER_FIELD_WATERPARK: String = "waterPark"
static let FILTER_FIELD_DEAL_NUMBER: String = "dealNumber"

static let FILTER_FIELD_JAN: String = "monthJan"
static let FILTER_FIELD_FEB: String = "monthFeb"
static let FILTER_FIELD_MAR: String = "monthMar"
static let FILTER_FIELD_APR: String = "monthApr"
static let FILTER_FIELD_MAY: String = "monthMay"
static let FILTER_FIELD_JUN: String = "monthJun"
static let FILTER_FIELD_JUL: String = "monthJul"
static let FILTER_FIELD_AUG: String = "monthAug"
static let FILTER_FIELD_SEP: String = "monthSep"
static let FILTER_FIELD_OCT: String = "monthOct"
static let FILTER_FIELD_NOV: String = "monthNov"
static let FILTER_FIELD_DEC: String = "monthDec"

static let NO_FILTER: String = "no_filter"
static let NO_FILTER_INT: Int = 999


static let REQUEST_LIMIT: Double = 15


// storage

static let GALLERY_REQUEST_CODE = 357

static let AGENTS_LOGO_STORAGE_FOLDER = "agents_logo"
static let DEALS_PICTURES_STORAGE_FOLDER = "deals_pictures"
static let AGENTS_LOGO = "agent_logo:"

// EXTRAS
static let PICTURE_NUMBER = "pic_number"


// Cloud messages
static let ALL_DEALS_TOPIC = "all_deals"

static let NAZOOZA_CHANNEL_ID = "nazooza_channel_id"



// REALTIME
static let EMAIL_REALTIME_DATABASE = "users_emails"


static let APP_URL_ANDROID = "www.google.com"
static let NAZOOZA_EMAIL = "info@nazooza.com"


static let TERMS_EXTRA = "terms_extra"
static let USER_EXTRA = "user_terms_extra"

}
