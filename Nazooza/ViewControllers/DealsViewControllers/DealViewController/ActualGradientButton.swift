//
//  ActualGradientButton.swift
//  Nazooza
//
//  Created by Reuven Berman on 26/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation
import UIKit
class ActualGradientButton: UIButton {

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }

    private lazy var gradientLayer: CAGradientLayer = {
        let l = CAGradientLayer()
        l.frame = self.bounds
        l.colors = [UIColor.colorPrimaryOrange().cgColor, UIColor.colorPrimaryPurple().cgColor]
        l.startPoint = CGPoint(x: 0.0, y: 1.0)
        l.endPoint = CGPoint(x: 1.0, y: 1.0)
        l.cornerRadius = self.bounds.height/2
        layer.insertSublayer(l, at: 0)
        return l
    }()
}


//
//    let gradientLayer = CAGradientLayer()
//    let colorTop = UIColor.colorPrimaryOrange().cgColor
//    let colorBottom = UIColor.colorPrimaryPurple().cgColor
//    gradientLayer.colors = [colorTop, colorBottom]
//    gradientLayer.locations = [0.0, 1.0]
//    gradientLayer.startPoint =
//    gradientLayer.endPoint =
//    return gradientLayer
//

class GradientView: UIView {

    override func layoutSubviews() {
        super.layoutSubviews()
        gradientLayer.frame = bounds
    }

    private lazy var gradientLayer: CAGradientLayer = {
        let l = CAGradientLayer()
        l.frame = self.bounds
        l.colors = [UIColor.colorPrimaryOrange().cgColor, UIColor.colorPrimaryPurple().cgColor]
        l.startPoint = CGPoint(x: 0.0, y: 1.0)
        l.endPoint = CGPoint(x: 1.0, y: 1.0)
        layer.insertSublayer(l, at: 0)
        return l
    }()
}
