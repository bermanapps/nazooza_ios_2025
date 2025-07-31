//
//  Utils.swift
//  Virtual Case Manager
//
//  Created by Reuven Berman on 05/09/2019.
//  Copyright © 2019 Reuven Berman. All rights reserved.
//

import Foundation
import UIKit

class Utils{
    
    class func UIColorFromRGB(rgbValue: UInt) -> UIColor {
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
    
    

}


