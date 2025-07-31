//
//  FilterItemTableTableViewCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 01/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class FilterItemTableTableViewCell: UITableViewCell {

    @IBOutlet weak var filterTitleLabel: UILabel!
    
    
    @IBOutlet weak var filterContentLabel: UILabel!
    
    @IBOutlet weak var openCloseImageView: UIImageView!
    
    @IBOutlet weak var iconFilterImageView: UIImageView!
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

    
    
    func configureCell(_ filterItem: FilterItem, _ indexNumber: Int){
        
        filterTitleLabel.text = filterItem.returnFilterName()
        filterContentLabel.text = filterItem.returnFilterContent()
        
        if(filterItem.doesHaveCustomValue()){
            setIconToCancel()
        }else{
            setIconToOpen()
        }
        
        if(indexNumber > 2){
            filterContentLabel.text = filterItem.returnDisplayFilterContent()
        }
        
        if(indexNumber == 0){
            filterContentLabel.text = filterItem.returnCountryContent()
        }
        
        switch indexNumber {
        case 0: iconFilterImageView.image = UIImage(named: "filter_icon_1.png")
        case 1: iconFilterImageView.image = UIImage(named: "filter_icon_2.png")
        case 2: iconFilterImageView.image = UIImage(named: "filter_icon_3.png")
        case 3: iconFilterImageView.image = UIImage(named: "filter_icon_4.png")
        case 4: iconFilterImageView.image = UIImage(named: "filter_icon_5.png")
        case 5: iconFilterImageView.image = UIImage(named: "filter_icon_6.png")
        case 6: iconFilterImageView.image = UIImage(named: "filter_icon_7.png")
        case 7: iconFilterImageView.image = UIImage(named: "filter_icon_8.png")
        case 8: iconFilterImageView.image = UIImage(named: "filter_icon_9.png")
        case 9: iconFilterImageView.image = UIImage(named: "filter_icon_10.png")
        case 10: iconFilterImageView.image = UIImage(named: "filter_icon_11.png")

                    
        default:
            print("2124: default")
        }
        
        
        
        
        
        
    }
    
    func setIconToCancel(){
        
        openCloseImageView.image = UIImage(systemName: "multiply")
        
    }
    
    func setIconToOpen(){
        
        openCloseImageView.image = UIImage(systemName: "chevron.down")
        
    }
    
    
    
}
