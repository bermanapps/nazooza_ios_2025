//
//  FiltersViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 01/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class FiltersViewController: UIViewController, UITableViewDelegate, UITableViewDataSource, communicationControllerCountry, filterCommunicationController, cityFilterCommunication  {
  
                
    @IBOutlet weak var clearAllButton: UIButton!
    @IBOutlet weak var filtersTableView: UITableView!
    @IBOutlet weak var filtersPageTitleLabel: UILabel!
    @IBOutlet weak var saveButton: UIButton!
    
    
    
    @IBAction func saveClicked(_ sender: Any) {
        
        openLoadDealsViewController()
        
        
    }
    
    @IBAction func clearAllClicked(_ sender: Any) {
        
        print("2124: clearAllClicked")
        
        filtersItemsArray[3].clearValue()
        
        for n in 0...10 {
            filtersItemsArray[n].clearValue()
        }
        
        let selectedValueFromUserDefaults = UserDefaultsHelper.getData(type: Int.self, forKey: .notificationsSetting)
        
        if(selectedValueFromUserDefaults == 1){
            // user had selected notifications only for specific country
            unsubscribeFromCurrentTopic()
            subscribeToAllNotifications()
        }
        
        
        
        //        filteredItem.clearValue()
        
        
        
        //        filtersItemsArray.forEach{_ in
        //
        //        }
        
        saveFiltersArray(self.filtersItemsArray)
        
        for filteredItem in filtersItemsArray{
            print("2124: Filter item value: \(filteredItem.filterValue)")
        }
        
        
        
        
        self.filtersTableView.reloadData()
        
        
        
    }
    
    
    var selectedCountry = ""
    var filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
    
    
    
    override func viewDidLoad() {
        
        print("2124: filtersItemsArray size \(filtersItemsArray.count)")
        
        if(filtersItemsArray.count==0){
            initFiltersArrayForFirstTime()
        }
        
        super.viewDidLoad()
        
        //        self.tabBarController?.tabBar.isHidden = true
        
        filtersPageTitleLabel.text = NSLocalizedString("filters", comment: "")
        
        clearAllButton.setTitle(NSLocalizedString("clear_all", comment: ""), for: .normal)
        
        saveButton.setTitle(NSLocalizedString("save", comment: ""), for: .normal)
        
        
        
//        saveButton.backgroundColor = .clear
//        saveButton.layer.cornerRadius = 5
//        saveButton.layer.borderWidth = 1
//        saveButton.layer.borderColor = UIColor.colorPrimaryOrange().cgColor
        
        
        
    }
    
    
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        11
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "FilterItemTableTableViewCell", for: indexPath) as! FilterItemTableTableViewCell
        
        cell.selectionStyle = .none
        
        cell.configureCell(filtersItemsArray[indexPath.row], indexPath.row)
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(imageTapped(tapGestureRecognizer:)))
        cell.openCloseImageView.tag = indexPath.row
        cell.openCloseImageView.isUserInteractionEnabled = true
        cell.openCloseImageView.addGestureRecognizer(tapGestureRecognizer)
        
        return cell
        
        
    }
    
    @objc func imageTapped(tapGestureRecognizer: UITapGestureRecognizer)
    {
        let tappedImage = tapGestureRecognizer.view as! UIImageView
        print("2124: Closed tapped. Row: \(tappedImage.tag)")
        
        self.filtersItemsArray[tappedImage.tag].filterValue = []
        
        saveFiltersArray(self.filtersItemsArray)
        
        self.filtersTableView.reloadData()
        
        if(tappedImage.tag==0){
            
            // also refresh city
            self.filtersItemsArray[1].filterValue = []
            saveFiltersArray(self.filtersItemsArray)
            self.filtersTableView.reloadData()
            
            let selectedValueFromUserDefaults = UserDefaultsHelper.getData(type: Int.self, forKey: .notificationsSetting)
            
            if(selectedValueFromUserDefaults == 1){
                // user had selected notifications only for specific country
                unsubscribeFromCurrentTopic()
                subscribeToAllNotifications()
                                                
            }
            
            
            
            
        }
        
        
        
        
    }
    
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        
        switch (indexPath.row) {
        case 0: do {
            
            print("2124: Country Clicked")
            
            DispatchQueue.main.async {
                
                let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                
                let chooseCountryVC = storyBoard.instantiateViewController(withIdentifier: "ChooseCountryViewController") as! ChooseCountryViewController
                
                chooseCountryVC.filterViewController = true
                
                chooseCountryVC.delegate = self
                
                self.present(chooseCountryVC, animated:true, completion:nil)
                
            }
            
            
            
            
            
            }
            
        case 1: do{
            print("2124: City clicked")
            
            DispatchQueue.main.async {
                     
                  
                     
                if(!self.filtersItemsArray[0].doesHaveCustomValue()){
                                
                    print("2124: No country selected")
                    self.basicDialog(titleRaw: "no_country_selected")
                    
                    
                }else{
                    
                    let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
                                      
                                      let chooseCityVC = storyBoard.instantiateViewController(withIdentifier: "ChooseCityViewController") as! ChooseCityViewController
                    
                    let country = self.filtersItemsArray[0].filterValue[0]
                    
                     print("2124: Country selected \(country)")
                    
                    chooseCityVC.country = country
                    
                                                       
                    chooseCityVC.filterDelegate = self
                    
                    chooseCityVC.filterViewController = true
                                    
                    self.present(chooseCityVC, animated:true, completion:nil)
                                    
                }
                
                
                 }
            
            
            
            }
            
            
        case 2: do{
            print("2124: Price clicked")
            
             DispatchQueue.main.async {
            
                self.choosePriceDialog(title: "only_deals_below", callback: { (priceEntered: String) -> Void in
                
                print("2124: Price returned \(priceEntered)")
                
                if(priceEntered.count==0){
                    print("2124: No Price returned")
                    return
                }
                
                self.filtersItemsArray[2].filterValue = [priceEntered]
                
                saveFiltersArray(self.filtersItemsArray)
                
                self.filtersTableView.reloadData()
                
            })
            
            }
            }
        case 3: do{
            
            // composition
            openMultipleSelecter(indexPath: indexPath.row,title: getCompositionTitle(),itemsArry: getCompositionRawArray())
            
            
            }
            
        case 4: do{
            
            // months
            openMultipleSelecter(indexPath: indexPath.row,title: getChooseMonthsMultipleTitle(),itemsArry: getMonthsRaw())
            
            
            }
            
        case 5: do{
            
            print("2142: getTypeTitle \(getTypeTitle())")
            
            // type
            openMultipleSelecter(indexPath: indexPath.row,title: getTypeTitle(),itemsArry: getTypeRawArray())
            
            
            }
            
        case 6: do{
            
            // day of week
            openMultipleSelecter(indexPath: indexPath.row,title: getDayOfWeekTitle(),itemsArry: getDayOfWeekRawArray())
            
            
            }
            
        case 7: do{
            
            // kosher
            openMultipleSelecter(indexPath: indexPath.row,title: getKosherTitle(),itemsArry: getKosherRawArray())
            
            
            }
            
        case 8: do{
            
            // meals
            openMultipleSelecter(indexPath: indexPath.row,title: getMealsTitle(),itemsArry: getMealsRawArray())
            
            
            }
            
        case 9: do{
            
            // water
            openMultipleSelecter(indexPath: indexPath.row,title: getWaterTitle(),itemsArry: getWaterRawArray())
            
            
            }
            
        case 10: do{
            
             DispatchQueue.main.async {
            // flights saturday
                self.chooseSaturdayFlightsDialog(callback: { (valueEntered: Bool) -> Void in
                
                print("2124: Value saturday flights \(valueEntered)")
                
                self.filtersItemsArray[10].filterValue = ["no_saturday_flights"]
                
                saveFiltersArray(self.filtersItemsArray)
                
                self.filtersTableView.reloadData()
                
            })
            }
            }
            
        default:
            print("Default")
        }
        
        
        
        
        
        
        
        
        
        
        
        
    }
    
    func openMultipleSelecter(indexPath: Int, title: String, itemsArry: [String]){
        
        DispatchQueue.main.async {
            
            print("2124: \(indexPath) clicked")
            
            
            
            let storyBoard : UIStoryboard = UIStoryboard(name: "Main", bundle:nil)
            
            let multipleSelectionVC = storyBoard.instantiateViewController(withIdentifier: "MultipleSelectionViewController") as! MultipleSelectionViewController
            
            multipleSelectionVC.items = itemsArry
            
            multipleSelectionVC.barTitle = title
            
            multipleSelectionVC.delegate = self
            
            multipleSelectionVC.index = indexPath
            
            
            self.present(multipleSelectionVC, animated:true, completion:nil)
            
        }
        
        
    }
    
    func backToFilterFromChooseCity(_ city: String) {
        print("2124: Back from choose city: \(city)")
      

    filtersItemsArray[1].filterValue = [city]
    
    saveFiltersArray(filtersItemsArray)
    
    filtersTableView.reloadData()
    
    
    
    
    
    }

    
    func backToFilterFromChooseCountry(_ country: String) {
        print("2124: Back from choos country: \(country)")
        
        filtersItemsArray[0].filterValue = [country]
        
        // clear city
        filtersItemsArray[1].filterValue = []
               
        saveFiltersArray(filtersItemsArray)
        
        filtersTableView.reloadData()
        
        let selectedValueFromUserDefaults = UserDefaultsHelper.getData(type: Int.self, forKey: .notificationsSetting)
        
        if(selectedValueFromUserDefaults == 1){
            // user had selected notifications only for specific country
            unsubscribeFromCurrentTopic()
            subscribeToSpecificCountry(countryName: country)
        }
        
        if(country == "ישראל" || country == "Israel" ){
            
            
            let alert = UIAlertController(title: NSLocalizedString("choose_area", comment: ""), message: NSLocalizedString("", comment: ""), preferredStyle: UIAlertController.Style.alert)
            
            
            alert.addAction(UIAlertAction(title:NSLocalizedString("north", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
                print("2124: North clicked")
                
                self.filtersItemsArray[0].filterValue = [country, "north"]
                saveFiltersArray(self.filtersItemsArray)
                self.filtersTableView.reloadData()
                
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("south", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
            
                print("2124: South clicked")
                self.filtersItemsArray[0].filterValue = [country, "south"]
                saveFiltersArray(self.filtersItemsArray)
                self.filtersTableView.reloadData()
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("center", comment: ""), style: UIAlertAction.Style.default, handler: { action in
                
                print("2124: Center clicked")
                self.filtersItemsArray[0].filterValue = [country, "center"]
                saveFiltersArray(self.filtersItemsArray)
                self.filtersTableView.reloadData()
                
            }))
            
            alert.addAction(UIAlertAction(title: NSLocalizedString("cancel", comment: ""), style: UIAlertAction.Style.destructive, handler: { action in
                
                print("2124: Cancel clicked")
                
            }))
            
            print("2124: Trying to display israel area alert")
            
            // show the alert
            
    
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.1) {
                self.present(alert, animated: true, completion: nil)
            }
            
            
            
        }
        
        
        
        
        
    }
    
    
    
    func backToFilterFromMultipleSelectionViewController(_ items: [String], _ index: Int) {
        print("2124: \(items) INDEX: \(index)")
        
        filtersItemsArray[index].filterValue = items
        
        saveFiltersArray(filtersItemsArray)
        
        filtersTableView.reloadData()
        
        
    }
    
}
