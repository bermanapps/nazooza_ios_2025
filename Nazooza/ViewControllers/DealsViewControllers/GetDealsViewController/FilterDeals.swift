//
//  FilterDeals.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

func filterDeals(_ dealsArray: [Deal])->[Deal]{
    
    var arrayToReturn: [Deal] = []
    
    let filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
    
   
    
        if(filtersItemsArray.count==0){
            print("2124: filters count \(filtersItemsArray.count)")
            return dealsArray
        }
    
    print("2124: filters count \(filtersItemsArray.count)")
    
    // 0 Country
    // 1 City
    // Price

    
    
    for currentDeal in dealsArray{
        
        // country
     
   
        
        if(filtersItemsArray[0].doesHaveCustomValue()){
            
            var usersFilteresCountry = filtersItemsArray[0].filterValue[0]
                       if (usersFilteresCountry=="Israel"){
                           usersFilteresCountry = "ישראל"
                       }
            
            if(currentDeal.country == usersFilteresCountry){
                print("2124:filterDeals: Country filter matched")
                
                // Area for Israel
                if(filtersItemsArray[0].filterValue.count>1 ){
                    print("2124: User has filtered Israels area")
                    
                    if(filtersItemsArray[0].filterValue[1]==currentDeal.area){
                        print("2124:filterDeals: Israel area filter matched")
                    }else{
                      
                        print("2124: Filter value 1: \(filtersItemsArray[0].filterValue[1])" )
                        
                        print("2124: currentDeal.area \(currentDeal.area ?? "NO_AREA")" )
                        
                        print("2124:filterDeals: Israel area filter not matched. Deal \(currentDeal.dealNumber!)")
                        
                        
                        
                        continue
                    }
                    
                    
//                    NSLocalizedString("shekel", comment: "")
                    
                    
                }else{
                    print("2124: User has not filtered Israels area")
                }
                
                
                
                
            }else{
                print("2124:filterDeals: Country filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
        }
        
        // city
        
        if(filtersItemsArray[1].doesHaveCustomValue()){
            
            if(currentDeal.city == filtersItemsArray[1].filterValue[0]){
                print("2124:filterDeals: City filter matched")
                
            }else{
                print("2124:filterDeals: City filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
        }
        
        
        // price
        
        if(filtersItemsArray[2].doesHaveCustomValue()){
            
            let priceDouble = Double(filtersItemsArray[2].filterValue[0])
            
            
            if(priceDouble != nil){
              
                print("2124:filterDeals: Price filter set to: \(priceDouble!)")
                      print("2124:filterDeals: Price of current deal: \(currentDeal.priceForCouple!)")
                      
                      if(currentDeal.priceForCouple! < priceDouble!){
                          print("2124:filterDeals: Price filter matched")
                          
                      }else{
                          print("2124:filterDeals: Price filter not matched. Deal \(currentDeal.dealNumber!) not added")
                          continue
                      }
            }
            
           
            
       
            
        }
        
        
        // composition
        
        if(filtersItemsArray[3].doesHaveCustomValue()){
            
            if(hasMatchingFiltersInArrays(filtersItemsArray[3].filterValue, currentDeal.composition ?? [])){
                print("2124:filterDeals: Composition matched")
            }else{
                print("2124:filterDeals: Composition filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
            
            
        }
        
        // months
        
        if(filtersItemsArray[4].doesHaveCustomValue()){
            
            var flag = false
            
            for filterMonth in filtersItemsArray[4].filterValue{
                
                if(dealContainsMonth(filterMonth, currentDeal.months!)){
                    flag = true
                }
                
            }
            
            if(flag){
                print("2124:filterDeals: Months filter matched")
            }else{
                print("2124:filterDeals: Months filter not matched.  Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
            
            
        }
        
        // type
        
        if(filtersItemsArray[5].doesHaveCustomValue()){
            
            let typeAsArray: [String] = [currentDeal.type!]
            
            
            if(hasMatchingFiltersInArrays(filtersItemsArray[5].filterValue, typeAsArray)){
                print("2124:filterDeals: Type matched")
            }else{
                print("2124:filterDeals: Type filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
            
            
        }
        
        
        // day of week
        
        if(filtersItemsArray[6].doesHaveCustomValue()){
            
            if(hasMatchingFiltersInArrays(filtersItemsArray[6].filterValue, currentDeal.dayOfWeek!)){
                print("2124:filterDeals: Day of week matched")
            }else{
                print("2124:filterDeals: Day of week filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
            
            
        }
        
        // kosher
        if(filtersItemsArray[7].doesHaveCustomValue()){
//            if(hasMatchingFiltersInArrays(filtersItemsArray[7].filterValue, currentDeal.kosher)){
//                print("2124:filterDeals: Kosher matched")
//            }else{
//                print("2124:filterDeals: Kosher filter not matched. Deal \(currentDeal.dealNumber!) not added")
//                continue
//            }
            
            if let kosherValue = currentDeal.kosher,
               hasMatchingFiltersInArrays(filtersItemsArray[7].filterValue, kosherValue) {
                print("2124:filterDeals: Kosher matched")
            } else {
                print("2124:filterDeals: Kosher filter not matched. Deal \(currentDeal.dealNumber ?? 0.0) not added")
                continue
            }
        }
        
        // meals
        if(filtersItemsArray[8].doesHaveCustomValue()){
            if(hasMatchingFiltersInArrays(filtersItemsArray[8].filterValue, currentDeal.meals!)){
                print("2124:filterDeals: Meals matched")
            }else{
                print("2124:filterDeals: Meals filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
        }
        
        // water
        if(filtersItemsArray[9].doesHaveCustomValue()){
            
            if(currentDeal.dealNumber == 63){
                print("2124:filterDeals: 63 db \(currentDeal.waterAttraction) ")
                print("2124:filterDeals: 63 filter \(filtersItemsArray[9].filterValue) ")
            }
            
           
            
            if(hasMatchingFiltersInArrays(filtersItemsArray[9].filterValue, currentDeal.waterAttraction ?? [""])){
                print("2124:filterDeals: Water matched")
            }else{
                print("2124:filterDeals: Water filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
            }
            
            
            
        }
        
        
        
        //         flights on sat
        if(filtersItemsArray[10].doesHaveCustomValue()){
            // only want deals without flights on saturday
            if(currentDeal.saturdayFlights ?? true){
                
                print("2124:filterDeals:  Saturday flights filter not matched. Deal \(currentDeal.dealNumber!) not added")
                continue
                
            }else{
                print("2124:filterDeals: No Saturday flights matched")
            }
        }
        
        // DEAL MADE IT TILL HERE, ADD HIM
        
        arrayToReturn.append(currentDeal)
        
    }
    
    
    return(arrayToReturn)
    
    
}



func hasMatchingFiltersInArrays(_ array1: [String], _ array2: [String])->Bool{
    
    let a = array1.filter () { array2.contains($0) }
    print("2124:filterDeals: Deals matched methods: \(a)")
    if(a.count>0){
        return true
    }else{
        return false
    }
    
}

func dealContainsMonth(_ filterMonths: String, _ currentDealMonths: [Bool])-> Bool{
    
    switch filterMonths {
    case "january":
        if(currentDealMonths[0]){
            return true
        }
    case "february":
     if(currentDealMonths[1]){
               return true
           }
  
    case "march":
    if(currentDealMonths[2]){
        return true
    }
    case "april":
    if(currentDealMonths[3]){
        return true
    }
    case "may":
    if(currentDealMonths[4]){
        return true
    }
    case "june":
    if(currentDealMonths[5]){
        return true
    }
    case "july":
    if(currentDealMonths[6]){
        return true
    }
    case "august":
    if(currentDealMonths[7]){
        return true
    }
    case "september":
    if(currentDealMonths[8]){
        return true
    }
    case "october":
    if(currentDealMonths[9]){
        return true
    }
    case "november":
    if(currentDealMonths[10]){
        return true
    }
    case "december":
    if(currentDealMonths[11]){
        return true
    }
    default:
        return false
    }
        
    
 return false
    
}
