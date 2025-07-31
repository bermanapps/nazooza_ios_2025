//
//  FilterItem.swift
//  Nazooza
//
//  Created by Reuven Berman on 01/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

struct FilterItem :Codable{
    var filterName: String
    var filterValue: [String]
    
    func returnFilterName() -> String{
        return  NSLocalizedString(filterName, comment: "")
    }
    
    
    func returnFilterContent() -> String{
        
        var stringToReturn = ""
        
        for currentValue in filterValue{
            stringToReturn = "\(stringToReturn) \(currentValue)"
        }
        return  stringToReturn
    }
    
    func returnCountryContent()->String{
        
        var stringToReturn = " "
        
        print("2124: \(filterValue)")
        
        if(filterValue.count==0){
            return  stringToReturn
        }
                        
        if(filterValue.count==1){
            stringToReturn  = filterValue[0]
        }else{
            stringToReturn = "\(filterValue[0]) \(NSLocalizedString(filterValue[1], comment: ""))"
        }
                        
        return  stringToReturn
        
        
    }
    
    func returnDisplayFilterContent() -> String{
           
           var stringToReturn = " "
           
           for currentValue in filterValue{
            
            let stringToAdd = NSLocalizedString(currentValue, comment: "")
            
            
               stringToReturn = "\(stringToReturn) \(stringToAdd)"
           }
           return  stringToReturn
       }
       
    
    func doesHaveCustomValue() -> Bool{
        if (filterValue.count>0){
            return true
        }else{
            return false
        }
    }
    
    mutating func clearValue(){
        filterValue = []
    }
    
    
}

