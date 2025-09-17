//
//  LoadFonts.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 16/04/25.
//

import Foundation
import UIKit

func setLabelFont(_ label: UILabel, fontName: String = "helvetica", fontSize: CGFloat = 16, color: UIColor = .white) {
    label.font = UIFont(name: fontName, size: fontSize)
    label.textColor = color
}

func setButtonFont(_ button: UIButton, fontName: String, fontSize: CGFloat, forState state: UIControl.State = .normal) {
    guard let font = UIFont(name: fontName, size: fontSize) else {
        print("Failed to load font: \(fontName)")
        return
    }
    
    // If the button already has a title for the state, create an attributed title
    if let currentTitle = button.title(for: state) {
        let attributes: [NSAttributedString.Key: Any] = [.font: font]
        let attributedTitle = NSAttributedString(string: currentTitle, attributes: attributes)
        button.setAttributedTitle(attributedTitle, for: state)
    } else {
        // Fallback: directly set the font on titleLabel
        button.titleLabel?.font = font
    }
}


func setfieldlFont(_ field: UITextField, fontName: String = "helvetica", fontSize: CGFloat = 15, color: UIColor = .black) {
    field.font = UIFont(name: fontName, size: fontSize)
    field.textColor = color
}
