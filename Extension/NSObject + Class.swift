//
//  NSObject + Class.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 16/04/25.
//

import Foundation

public extension NSObject {
    
    var className: String {
        String(describing: type(of: self)).components(separatedBy: ".").first!
    }
    
    class var className: String {
        String(describing: self).components(separatedBy: ".").first!
    }
}
