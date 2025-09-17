//
//  UIButton + Extension.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 16/04/25.
//

import Foundation
import UIKit

extension UIButton {
    func makeroundButton(){
        layer.cornerRadius = layer.frame.height / 2
    }
    
    func applyCornerRedius(_ cornerRadius: CGFloat) {
        layer.cornerRadius = cornerRadius
        layer.masksToBounds = true
    }
    
}

