//
//  NumberExtensions.swift
//  Nazooza
//
//  Created by Reuven Berman on 18/05/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import Foundation

extension Int {
    func withCommas() -> String {
        let numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        return numberFormatter.string(from: NSNumber(value:self))!
    }
}
