//
//  TabBarMainViewController.swift
//  Nazooza
//
//  Created by Reuven Berman on 07/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class TabBarMainViewController: UITabBarController {
    
    var totalProfits = ""
    var totalDeals = 0
    var agentsArray = [Agent]()
    var dealsArray = [Deal]()
    var dealsArrayToDisplay = [Deal]() {
        didSet {
            print("Deals are setting")
        }
    }
    var lastDealNumberOfDownloadedDeals = 0
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        tabBar.items?[0].title = NSLocalizedString("home_page", comment: "")
        tabBar.items?[1].title = NSLocalizedString("filters", comment: "")
        tabBar.items?[2].title = NSLocalizedString("departure_country", comment: "")
        tabBar.items?[3].title = NSLocalizedString("notifications", comment: "")
        tabBar.items?[4].title = NSLocalizedString("agent_area", comment: "")
        // Do any additional setup after loading the view.
//        var mainTab = self.tabBarController?.viewControllers![0] as! MainDealsViewController
        let vc = self.viewControllers![0] as! MainDealsViewController
//        vc.templateForCell = templates
//
        vc.totalProfits = totalProfits
        vc.totalDeals = totalDeals
        vc.agentsArray = agentsArray
        vc.dealsArray = dealsArray
        vc.dealsArrayToDisplay = dealsArray
        vc.lastDealNumberOfDownloadedDeals = lastDealNumberOfDownloadedDeals
        
        print("2124:TabBarMainViewController Deal array count: \(dealsArray.count)")
        
    }
}
