//
//  DisplayTextHelpers.swift
//  Nazooza
//
//  Created by Reuven Berman on 26/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

func getMonthsStringFromBoolArray(_ monthsBoolArray: [Bool])->String{
    
    var monthsString = ""
    
    let fullMonthsArray = getFullListOfMonthsToDisplay()
    
    for (index, element) in monthsBoolArray.enumerated() {
        print("Month \(index): \(element)")
        
        if(element){
            monthsString = "\(monthsString) \(fullMonthsArray[index])"
        }
        
        
    }
    
    
    return monthsString
    
}


func getMonthsBoolArrayFromStringArray(monthsStringArray: [String])->[Bool]{
    
    var monthsBoolArray = [false, false, false, false, false, false, false, false, false, false, false, false ]
    
    for monthString in monthsStringArray{
        
        switch monthString {
            case "january": monthsBoolArray[0] = true
            case "february": monthsBoolArray[1] = true
            case "march": monthsBoolArray[2] = true
            case "april": monthsBoolArray[3] = true
            case "may": monthsBoolArray[4] = true
            case "june": monthsBoolArray[5] = true
            case "july": monthsBoolArray[6] = true
            case "august": monthsBoolArray[7] = true
            case "september": monthsBoolArray[8] = true
            case "october": monthsBoolArray[9] = true
            case "november": monthsBoolArray[10] = true
            case "december": monthsBoolArray[11] = true
        
        default:
            print("2124: Default")
        }
                
        
    }
        
        
    
    
    return monthsBoolArray
    
}






func getFullListOfMonthsToDisplay()->[String]{
    
    var months: [String] = []
    
    months.append(NSLocalizedString("january", comment: ""))
    months.append(NSLocalizedString("february", comment: ""))
    months.append(NSLocalizedString("march", comment: ""))
    months.append(NSLocalizedString("april", comment: ""))
    months.append(NSLocalizedString("may", comment: ""))
    months.append(NSLocalizedString("june", comment: ""))
    months.append(NSLocalizedString("july", comment: ""))
    months.append(NSLocalizedString("august", comment: ""))
    months.append(NSLocalizedString("september", comment: ""))
    months.append(NSLocalizedString("october", comment: ""))
    months.append(NSLocalizedString("november", comment: ""))
    months.append(NSLocalizedString("december", comment: ""))
    
    
    return months
       
}

func getMonthsRaw()->[String]{
    
    var months: [String] = []
    
    months.append("january")
    months.append("february")
    months.append("march")
    months.append("april")
    months.append("may")
    months.append("june")
    months.append("july")
    months.append("august")
    months.append("september")
    months.append("october")
    months.append("november")
    months.append("december")
    
    
    return months
    
    
}

func getMonthsTitle()-> String{
    return NSLocalizedString("for_months", comment: "")
}


func getChooseMonthsMultipleTitle()-> String{
    return NSLocalizedString("choose_months_multiple", comment: "")
}


func getCompositionRawArray() -> [String] {
    var composition: [String] = []
    composition.append("family")
    composition.append("couple")
    composition.append("adults_only")
    composition.append("couples_and_families")
    return composition
}

func getCompositionTitle()-> String{
    return NSLocalizedString("family_composition", comment: "")
}

func getTypeArray()->[String] {
    var type: [String] = []
    type.append(NSLocalizedString("hotel", comment: ""))
    type.append(NSLocalizedString("hostel", comment: ""))
    type.append(NSLocalizedString("kibbutz", comment: ""))
    type.append(NSLocalizedString("tzimmer", comment: ""))
    type.append(NSLocalizedString("villa", comment: ""))
    type.append(NSLocalizedString("apartment", comment: ""))
    type.append(NSLocalizedString("village", comment: ""))
    type.append(NSLocalizedString("camping", comment: ""))
    type.append(NSLocalizedString("organised_trip_abroad", comment: ""))
    type.append(NSLocalizedString("organised_trip_israel", comment: ""))
    type.append(NSLocalizedString("rooms_tzimmer_per_hour", comment: ""))
    type.append(NSLocalizedString("sailing", comment: ""))
    return type
}

func getTypeRawArray()->[String]{
    
    var type: [String] = []
    type.append("hotel")
    type.append("hostel")
    type.append("kibbutz")
    type.append("tzimmer")
    type.append("villa")
    type.append("apartment")
    type.append("village")
    type.append("camping")
    type.append("organised_trip_abroad")
    type.append("organised_trip_israel")
    type.append("rooms_tzimmer_per_hour")
    type.append("sailing")
    
    return type
    
}

func getTypeTitle()->String{
    return NSLocalizedString("type", comment: "")
}


func getDayOfWeekArray()->[String]{
    
    var dayOfWeek: [String] = []
    dayOfWeek.append(NSLocalizedString("midweek", comment: ""))
    dayOfWeek.append(NSLocalizedString("weekend", comment: ""))
  
    return dayOfWeek
    
}

func getDayOfWeekRawArray()->[String]{
    
    var dayOfWeek: [String] = []
    dayOfWeek.append("midweek")
    dayOfWeek.append("weekend")
 
    

    return dayOfWeek
    
}

func getDayOfWeekTitle()->String{
    return NSLocalizedString("day_of_weak", comment: "")
}


func getKosherArray()->[String]{
    
    var kosher: [String] = []
    kosher.append(NSLocalizedString("kosher_place", comment: ""))
    kosher.append(NSLocalizedString("near_chabad", comment: ""))
    kosher.append(NSLocalizedString("near_kosher_restaurants", comment: ""))
    return kosher
    
}

func getKosherRawArray()->[String]{
    
    var kosher: [String] = []
    kosher.append("kosher_place")
    kosher.append("near_chabad")
    kosher.append("near_kosher_restaurants")
    return kosher
    
}

func getKosherTitle()->String{
    return NSLocalizedString("kosher", comment: "")
}


func getMealsArray()->[String]{
    
    var meals: [String] = []
    meals.append(NSLocalizedString("meal_all_included", comment: ""))
    meals.append(NSLocalizedString("sleep_only", comment: ""))
    meals.append(NSLocalizedString("breakfast", comment: ""))
    meals.append(NSLocalizedString("half_pensioner", comment: ""))
    meals.append(NSLocalizedString("full_pensioner", comment: ""))
    return meals
    
}

func getMealsRawArray()->[String]{
    
    var meals: [String] = []
    meals.append("meal_all_included")
    meals.append("sleep_only")
    meals.append("breakfast")
    meals.append("half_pensioner")
    meals.append("full_pensioner")
    return meals
    
}

func getMealsTitle()->String{
    return NSLocalizedString("meals", comment: "")
}


func getWaterArray()->[String]{
    
    var water: [String] = []
    water.append(NSLocalizedString("waterpark", comment: ""))
    water.append(NSLocalizedString("beach", comment: ""))
    water.append(NSLocalizedString("pool", comment: ""))
    water.append(NSLocalizedString("heated_pool", comment: ""))
    water.append(NSLocalizedString("jacuzzi", comment: ""))
    water.append(NSLocalizedString("spa", comment: ""))
    return water
    
}

func getWaterRawArray()->[String]{
    
    var water: [String] = []
    water.append("waterpark")
    water.append("beach")
    water.append("pool")
    water.append("heated_pool")
    water.append("jacuzzi")
    water.append("spa")
    return water
    
}

func getWaterTitle()->String{
    return NSLocalizedString("water_attraction", comment: "")
}
