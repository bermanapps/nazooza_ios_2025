//
//  NotificationsViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 11/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class NotificationsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    @IBOutlet weak var titleLabel: UILabel!
    
    @IBOutlet weak var subtitleLabel: UILabel!
    
    var items: [String] = ["all_notifications", "country_according_to_filter", "turn_off_all_notifications"]
    
    var selectedItems = [String]()
    @IBOutlet weak var notificationsTableView: UITableView!
    
    let cellReuseIdentifier = "cell"
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        titleLabel.text = NSLocalizedString("notifications", comment: "")
        subtitleLabel.text = NSLocalizedString("only_notified_with_deals_from_your_selected_departure_country", comment: "")
        
        notificationsTableView.delegate = self
        notificationsTableView.dataSource = self
        notificationsTableView.register(UITableViewCell.self, forCellReuseIdentifier: cellReuseIdentifier)
        
        notificationsTableView.separatorStyle = UITableViewCell.SeparatorStyle.none
           
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        print("2124: NotificationsViewController View will appear")
        notificationsTableView.reloadData()
        
        let filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
        
        if(filtersItemsArray[0].doesHaveCustomValue()){
            
                 
        }else{
            print("2124: User has no filtered country")
            
            let selectedValueFromUserDefaults = UserDefaultsHelper.getData(type: Int.self, forKey: .notificationsSetting)
            print("2124: selectedValueFromUserDefaults: \(selectedValueFromUserDefaults ?? 999)")
            
            let index0 = IndexPath(row: 0, section: 0)
            let index1 = IndexPath(row: 1, section: 0)
            let index2 = IndexPath(row: 2, section: 0)
            
            if (selectedValueFromUserDefaults==1){
                self.notificationsTableView.cellForRow(at: index0)?.accessoryType = .checkmark
                self.notificationsTableView.cellForRow(at: index1)?.accessoryType = .none
                self.notificationsTableView.cellForRow(at: index2)?.accessoryType = .none
            }
                        
        }
        
        
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        items.count
    }
    
    
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        
        let cell: UITableViewCell = tableView.dequeueReusableCell(withIdentifier: cellReuseIdentifier)!
        
        cell.textLabel?.text = NSLocalizedString(items[indexPath.row], comment: "")
        
        if(indexPath.row==1){
            
            let filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
            
            if(filtersItemsArray[0].doesHaveCustomValue()){
                let usersFilteredCountry = filtersItemsArray[0].filterValue[0]
                print("2124: User has filtered country: \(usersFilteredCountry)")
                cell.textLabel?.text = "\(NSLocalizedString(items[indexPath.row], comment: "")) - \(usersFilteredCountry)"
            }else{
                print("2124: User has NO filtered country:")
                cell.textLabel?.text = "\(NSLocalizedString(items[indexPath.row], comment: "")) - \(NSLocalizedString("not_chosen", comment: ""))"
            }
            
           
            
            
            
        }
        
        cell.selectionStyle = .none
        
        cell.textLabel?.font = UIFont(name:"Avenir", size:22)
        
        let selectedValueFromUserDefaults = UserDefaultsHelper.getData(type: Int.self, forKey: .notificationsSetting)
        
        print("2124: selectedValueFromUserDefaults: \(selectedValueFromUserDefaults ?? 999)")
        
        if(selectedValueFromUserDefaults==nil){
            if(indexPath.row == 0){
                cell.accessoryType = .checkmark
            }else{
                cell.accessoryType = .none
            }
        }
        
        if(indexPath.row == selectedValueFromUserDefaults){
            cell.accessoryType = .checkmark
        }else{
            cell.accessoryType = .none
        }
        
        //        cell.accessoryType = .checkmark
        
        
        return cell
        
    }
    
    var lastSelection: NSIndexPath!
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        
        
        
        let index0 = IndexPath(row: 0, section: 0)
        let index1 = IndexPath(row: 1, section: 0)
        let index2 = IndexPath(row: 2, section: 0)
        
        switch indexPath.row {
        case 0:
            
            unsubscribeFromCurrentTopic()
            
            self.notificationsTableView.cellForRow(at: index0)?.accessoryType = .checkmark
            self.notificationsTableView.cellForRow(at: index1)?.accessoryType = .none
            self.notificationsTableView.cellForRow(at: index2)?.accessoryType = .none
            subscribeToAllNotifications()
            
        case 1:
            
            var usersFilteredCountry = ""
            
            let filtersItemsArray: [FilterItem] = getFiltersFromDefaults()
            
            if(filtersItemsArray[0].doesHaveCustomValue()){
                
                unsubscribeFromCurrentTopic()
                
                usersFilteredCountry = filtersItemsArray[0].filterValue[0]
                print("2124: User has filtered country: \(usersFilteredCountry)")
                subscribeToSpecificCountry(countryName: usersFilteredCountry)
                
                self.notificationsTableView.cellForRow(at: index0)?.accessoryType = .none
                self.notificationsTableView.cellForRow(at: index1)?.accessoryType = .checkmark
                self.notificationsTableView.cellForRow(at: index2)?.accessoryType = .none
                
            }else{
                print("2124: User has no filtered country")
                
//                    let tabBarController = UIApplication.shared.keyWindow?.rootViewController as! UITabBarController
//                    tabBarController.selectedIndex = tabIndex
//                    self.presentingViewController!.presentingViewController!.dismiss(animated: true, completion: {})
                
                self.tabBarController!.selectedIndex = 1
                
                
            }
            
            
            
            
        case 2:
            
            unsubscribeFromCurrentTopic()
            
            self.notificationsTableView.cellForRow(at: index0)?.accessoryType = .none
            self.notificationsTableView.cellForRow(at: index1)?.accessoryType = .none
            self.notificationsTableView.cellForRow(at: index2)?.accessoryType = .checkmark
        default:
            print("no match")
        }
        
        
        print("2124: select \(indexPath.row)")
        
        UserDefaultsHelper.setData(value: indexPath.row, key: .notificationsSetting)
        print("2124: notificationsSetting pref set to: \(indexPath.row)")
        
        
        
        
        
    }
    
    
    
}


