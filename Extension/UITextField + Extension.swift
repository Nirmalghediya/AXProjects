//
//  UITextField + Extension.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 16/04/25.
//

import UIKit


extension UITextField {
    func applylightBorder(textfield:UITextField,placeholder:String){
       
        textfield.placeholder = placeholder
        let attributes: [NSAttributedString.Key: Any] = [
            .foregroundColor: UIColor.systemGray
        ]

        textfield.attributedPlaceholder = NSAttributedString(string: textfield.placeholder ?? "", attributes: attributes)
    }
}
