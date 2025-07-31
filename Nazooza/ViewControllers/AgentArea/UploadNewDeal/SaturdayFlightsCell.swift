//
//  SaturdayFlightsCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 17/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class SaturdayFlightsCell: UITableViewCell {

    
    @IBOutlet weak var saturadayFlightsLabel: UILabel!
    
    @IBOutlet weak var saturdayFlightsSwitch: UISwitch!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
