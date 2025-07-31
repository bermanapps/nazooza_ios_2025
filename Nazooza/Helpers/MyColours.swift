//
//  MyColours.swift
//  Virtual Case Manager
//
//  Created by Reuven Berman on 05/09/2019.
//  Copyright © 2019 Reuven Berman. All rights reserved.
//

import Foundation
import UIKit

//class MyColours{

extension UIColor{
    
    static func colorPrimaryOrange() -> UIColor{
        
        return Utils.UIColorFromRGB(rgbValue: 0xDB7834)
    }
    
    
    static func colorPrimaryPurple() -> UIColor{
        
        return Utils.UIColorFromRGB(rgbValue: 0xD4376B)
    }
    
    static func colorBrightBlue() -> UIColor{
        
        return Utils.UIColorFromRGB(rgbValue: 0x00ddff)
        
    }
    
    
    
    
    
    
    
    
}

extension CAGradientLayer{
    
    static func nazoozaGradient() -> CAGradientLayer{
        
        let gradientLayer = CAGradientLayer()
        let colorTop = UIColor.colorPrimaryOrange().cgColor
        let colorBottom = UIColor.colorPrimaryPurple().cgColor
        gradientLayer.colors = [colorTop, colorBottom]
        gradientLayer.locations = [0.0, 1.0]
        gradientLayer.startPoint = CGPoint(x: 0.0, y: 1.0)
        gradientLayer.endPoint = CGPoint(x: 1.0, y: 1.0)
        return gradientLayer
        
    }
    
}


//}









