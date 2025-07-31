//
//  NazoozaTitleCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class NazoozaTitleCell: UITableViewCell {

    
    @IBOutlet weak var titleLabelRight: UILabel!
    @IBOutlet weak var titleLabelLeft: UILabel!
    
//    @IBOutlet weak var subtitleLabel: UILabel!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    func configureCell(){
        
        
        if #available(iOS 9.0, *) {
               if UIView.userInterfaceLayoutDirection(
                 for: titleLabelRight.semanticContentAttribute) == .rightToLeft {
                // The view is shown in right-to-left mode right now.
                titleLabelRight.isHidden = true
                titleLabelLeft.isHidden = false
                
                
               }else{
                // The view is shown in left-to-right mode right now.
                titleLabelRight.isHidden = false
                titleLabelLeft.isHidden = true
                
               }
             } else {
            
                 if UIApplication.shared.userInterfaceLayoutDirection == .rightToLeft {
                     
                     // The app is in right-to-left mode
                    titleLabelRight.isHidden = true
                    titleLabelLeft.isHidden = false
                     
                     
                 }else{
                    titleLabelRight.isHidden = false
                    titleLabelLeft.isHidden = true
                 }
             }
    }
    
    
}
