//
//  AgentLogoCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 16/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class AgentLogoCell: UITableViewCell {

    
    @IBOutlet weak var logoImageView: UIImageView!
    
    @IBOutlet weak var chooseLogoButton: UIButton!
    
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
