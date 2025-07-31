//
//  DealFieldCellLabel.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class DealFieldCellLabel: UITableViewCell {
    
    
    @IBOutlet weak var titleLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func makeWritingRed(){
        titleLabel.textColor = UIColor.red
        
    }
    
    func makeWritingGrey(){
        titleLabel.textColor = UIColor.darkGray
        
    }
    
    
    func configureCell(){
  
        titleLabel.layer.cornerRadius = 10
        titleLabel.layer.masksToBounds = true
        titleLabel.layer.borderWidth = 1
        titleLabel.layer.borderColor = UIColor.label.cgColor
        
    }

}
