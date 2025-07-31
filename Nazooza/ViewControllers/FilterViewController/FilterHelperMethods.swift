//
//  FilterHelperMethods.swift
//  Nazooza
//
//  Created by Reuven Berman on 01/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

func initFiltersArrayForFirstTime() -> [FilterItem]{
    
    
    // First time array:
    
    let country = FilterItem(filterName: "country", filterValue: [])
    let city = FilterItem(filterName: "city", filterValue: [])
    let price = FilterItem(filterName: "price_per_person", filterValue: [])
    let composition = FilterItem(filterName: "family_composition", filterValue: [])
    let months = FilterItem(filterName: "for_months", filterValue: [])
    let type = FilterItem(filterName: "type", filterValue: [])
    let dayOfWeek = FilterItem(filterName: "day_of_weak", filterValue: [])
    let kosher = FilterItem(filterName: "kosher", filterValue: [])
    let meals = FilterItem(filterName: "meals", filterValue: [])
    let waterAttractions = FilterItem(filterName: "water_attraction", filterValue: [])
    let saturdayFlights = FilterItem(filterName: "saturday_flights", filterValue: [])
    
    var filtersArray = [FilterItem]()
    
    filtersArray.append(country)
    filtersArray.append(city)
    filtersArray.append(price)
    filtersArray.append(composition)
    filtersArray.append(months)
    filtersArray.append(type)
    filtersArray.append(dayOfWeek)
    filtersArray.append(kosher)
    filtersArray.append(meals)
    filtersArray.append(waterAttractions)
    filtersArray.append(saturdayFlights)
    
    print("2124: Filter pref defaults set up")
              
    saveFiltersArray(filtersArray)
    
    return filtersArray
    
    
}

func getFiltersFromDefaults() -> [FilterItem]{
    
    let dummy: [FilterItem] = []
    
    // get items from defaults
    if let data = UserDefaults.standard.value(forKey:"filtersArray") as? Data {
        let filtersItemsFromDefaults = try? PropertyListDecoder().decode(Array<FilterItem>.self, from: data)
        
        print(filtersItemsFromDefaults?.count)
        
        for filterItem in filtersItemsFromDefaults!{
            print(filterItem.filterValue)
              }
        
        return filtersItemsFromDefaults ?? dummy
        
    }
    
    return dummy
}


func saveFiltersArray(_ filtersArray: [FilterItem]) {

     UserDefaults.standard.set(try? PropertyListEncoder().encode(filtersArray), forKey:"filtersArray")

}
