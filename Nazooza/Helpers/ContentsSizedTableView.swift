//
//  ContentsSizedTableView.swift
//  Nazooza
//
//  Created by Reuven Berman on 04/06/2020.
//  Copyright © 2020 Nazooza. All rights reserved.
//

import UIKit

final class ContentSizedTableView: UITableView {
    override var contentSize:CGSize {
        didSet {
            invalidateIntrinsicContentSize()
        }
    }

    override var intrinsicContentSize: CGSize {
        layoutIfNeeded()
        return CGSize(width: UIView.noIntrinsicMetric, height: contentSize.height)
    }
}
