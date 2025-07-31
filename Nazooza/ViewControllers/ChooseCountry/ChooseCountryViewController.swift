//
//  ChooseCountryViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 17/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit


protocol communicationControllerCountry {
    func backToFilterFromChooseCountry(_ country: String)
    
}

protocol communicationDepartureCountry {
    func backToDepartureFromChooseCountry(_ country: String)
    
}


class ChooseCountryViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, UISearchBarDelegate {
    
    var delegate: communicationControllerCountry? = nil
    var depatureDelegate: communicationDepartureCountry? = nil
    
    @IBOutlet weak var countriesTableView: UITableView!
    
    @IBOutlet weak var searchBar: UISearchBar!
    
    var countryNameList: [String] = getCountriesList()
    
    var filterViewController = false
    var departureViewController = false
    
    
    var filteredData: [String]!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        searchBar.delegate = self
        filteredData = countryNameList
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        
        return filteredData.count
        
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        let countrySelected = filteredData[indexPath.row]
        
        print("2124: ChooseCountryViewController: Country selected: \(countrySelected)")
        
        let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
        
        
        if(filterViewController){
            
            print("2124: filterViewController called")
            
            self.delegate?.backToFilterFromChooseCountry(countrySelected)
            
            
            navigationController?.popViewController(animated: true)
            
            dismiss(animated: true, completion: nil)
            
            
            
        }else if (departureViewController){
            
            print("2124: departureViewController called")
            
            self.depatureDelegate?.backToDepartureFromChooseCountry(countrySelected)
            
            navigationController?.popViewController(animated: true)
            
            dismiss(animated: true, completion: nil)
            
            
            
            
        }
        
        
        
        
        
        
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "country_cell", for: indexPath) as! ChooseCountryCellTableViewCell
        
        cell.countryLabel.text = filteredData[indexPath.row]
        
        
        return cell
        
        
    }
    
    // This method updates filteredData based on the text in the Search Box
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        // When there is no text, filteredData is the same as the original data
        // When user has entered text into the search box
        // Use the filter method to iterate over all items in the data array
        // For each item, return true if the item should be included and false if the
        // item should NOT be included
        filteredData = searchText.isEmpty ? countryNameList : countryNameList.filter({(dataString: String) -> Bool in
            // If dataItem matches the searchText, return true to include it
            return dataString.range(of: searchText, options: .caseInsensitive) != nil
        })
        
        countriesTableView.reloadData()
    }
    
    
    
    
    
    
    
    
}
