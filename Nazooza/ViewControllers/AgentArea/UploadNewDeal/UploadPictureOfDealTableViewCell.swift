//
//  UploadPictureOfDealTableViewCell.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

class UploadPictureOfDealTableViewCell: UITableViewCell {
    
    
    @IBOutlet weak var loadingIndicator: UIActivityIndicatorView!
    
    @IBOutlet weak var dealPhotoImageView: UIImageView!
    
    @IBOutlet weak var choosePictureButton: UIButton!
    
    @IBOutlet weak var footerLabel: UILabel!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        self.footerLabel.text = NSLocalizedString("upload_image_message_indicator", comment: "")
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }

}
