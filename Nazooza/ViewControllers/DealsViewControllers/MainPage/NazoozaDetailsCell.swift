//
//  FirstViewTableViewCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class NazoozaDetailsCell: UITableViewCell {
    
    
    @IBOutlet weak var dealsTitleLabel: UILabel!
    
    @IBOutlet weak var profitsTitleLabel: UILabel!
    
    @IBOutlet weak var numberOfDealsLabel: UILabel!
    
    @IBOutlet weak var profitsLabel: UILabel!
    

    
        
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
        // Configure the view for the selected state
    }

}
