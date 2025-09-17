//
//  UIView + Extension.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 16/04/25.
//

import UIKit
import UIKit

extension UIView {
    var parentViewController: UIViewController? {
        var responder: UIResponder? = self
        while let nextResponder = responder?.next {
            if let viewController = nextResponder as? UIViewController {
                return viewController
            }
            responder = nextResponder
        }
        return nil
    }
}


extension UIView {
    func makeCircular() {
            self.layer.cornerRadius = self.frame.size.width / 2
            self.layer.masksToBounds = true
        }
    
    func applylightborder(redius: CGFloat){
        layer.borderWidth = 1.0
        layer.borderColor = UIColor(hex: "#A6CFFE").cgColor
        layer.cornerRadius = redius
    }
    
    func applydarkborder(redius: CGFloat){
        backgroundColor = .clear
        layer.borderWidth = 1.0
        layer.borderColor = UIColor(hex: "A9A9A9").cgColor
        layer.cornerRadius = redius
    }
    
    func applyblueborder(redius: CGFloat){
        backgroundColor = .clear
        layer.borderWidth = 1.0
        layer.borderColor = UIColor(hex: "021359").cgColor
        layer.cornerRadius = redius
    }
    
    func applygrayborder(redius: CGFloat){
        backgroundColor = .clear
        layer.borderWidth = 1.0
        layer.borderColor = UIColor(hex: "A9A9A9").cgColor
        layer.cornerRadius = redius
    }
    
    func applyTopShadow(
            color: UIColor = UIColor(hex: "#3F4C60"),
            opacity: Float = 0.15,
            radius: CGFloat = 4,
            offsetY: CGFloat = -4
        ) {
            self.layer.masksToBounds = false
            self.layer.shadowColor = color.cgColor
            self.layer.shadowOpacity = opacity
            self.layer.shadowRadius = radius
            self.layer.shadowOffset = CGSize(width: 0, height: offsetY)
        }
    

        func copyView<T: UIView>() -> T? {
            print("Copying View: \(self)")
            guard let archivedData = try? NSKeyedArchiver.archivedData(withRootObject: self, requiringSecureCoding: false),
                  let copiedView = try? NSKeyedUnarchiver.unarchivedObject(ofClass: T.self, from: archivedData) else {
                print("Error: Could not archive/unarchive view")
                return nil
            }
            return copiedView
        }
    
    func showToast(message: String, duration: TimeInterval) {
          let toastLabel = UILabel()
          toastLabel.text = message
          toastLabel.textColor = .white
          toastLabel.backgroundColor = UIColor.black.withAlphaComponent(0.7)
          toastLabel.textAlignment = .center
          toastLabel.font = UIFont.systemFont(ofSize: 14)
          toastLabel.alpha = 1.0
          toastLabel.layer.cornerRadius = 10
          toastLabel.clipsToBounds = true
          
          let textSize = toastLabel.intrinsicContentSize
          let labelWidth = min(textSize.width + 40, frame.width - 40)
          let labelHeight = textSize.height + 20
          toastLabel.frame = CGRect(x: (frame.width - labelWidth) / 2,
                                    y: frame.height - 100,
                                    width: labelWidth,
                                    height: labelHeight)
          
          addSubview(toastLabel)
          
          UIView.animate(withDuration: 0.5, delay: duration, options: .curveEaseOut, animations: {
              toastLabel.alpha = 0.0
          }) { _ in
              toastLabel.removeFromSuperview()
          }
      }
    
}
