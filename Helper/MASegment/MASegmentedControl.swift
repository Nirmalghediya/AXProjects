//
//  MASegmentedControl.swift
//  DIY Realty
//
//  Created by Jaydeep Patel on 24/04/25.
//

import Foundation
import UIKit

@IBDesignable
public class MASegmentedControl: UIControl {
    static let imageInsets: UIEdgeInsets = UIEdgeInsets.init(top: 10, left: 10, bottom: 10, right: 10)
    static let bottomLineThumbViewHeight: CGFloat = 5.0
    internal var buttons = [UIButton]()
    internal var thumbView: UIView = {
        
        return UIView()
    }()
    @IBInspectable private var buttonImages: [UIImage] = [] {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable internal var buttonTitles: [String] = [] {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable private var buttonColors: [UIColor] = [] {
        didSet {
            updateView()
        }
    }
    
    public var selectedSegmentIndex = 0
    {
        didSet {
            self.setSelectedIndex(to: selectedSegmentIndex)
        }
    }

    @IBInspectable public var padding: CGFloat = 0 {
        didSet {
            self.updateView()
        }
    }
    
    @IBInspectable public var customBorderWidth: CGFloat = 0 {
        didSet {
            layer.borderWidth = customBorderWidth
        }
    }
    
    @IBInspectable public var customBorderColor: UIColor = .clear {
        didSet {
            layer.borderColor = customBorderColor.cgColor
        }
    }
    
    @IBInspectable public var animationDuration: CGFloat = 0.3
    @IBInspectable public var thumbViewAlpha: CGFloat = 1.0 {
        didSet {
            self.thumbView.alpha = thumbViewAlpha
        }
    }

    //segmented
    @IBInspectable public var segmentedBackGroundColor: UIColor = .clear {
        didSet {
            self.backgroundColor = segmentedBackGroundColor
        }
    }
    
    //thumbView
    @IBInspectable public var thumbViewColor: UIColor = .darkGray {
        didSet {
            updateView()
        }
    }
    
    // MARK: SEGMENTED CONTROL WITH TEXT
    @IBInspectable public var textColor: UIColor = .lightGray {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable public var selectedTextColor: UIColor = .white {
        didSet {
            updateView()
        }
    }
    
    /// Font for title in segmented control
    public var titlesFont: UIFont? {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable public var buttonColorForNormal: UIColor = .lightGray {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable public var buttonColorForSelected: UIColor = .darkGray {
        didSet {
            updateView()
        }
    }

    @IBInspectable public var imageForItemWithDynamicColors: UIImage? {
        didSet {
            updateView()
        }
    }
    
    public var fillEqually: Bool = false {
        didSet {
            self.layoutSubviews()
        }
    }
    
    public var itemsWithText: Bool = false {
        didSet {
            self.updateView()
        }
    }
    
    public var roundedControl: Bool = false {
        didSet {
            self.updateView()
        }
    }
    
    public var bottomLineThumbView: Bool = false {
        didSet {
            self.updateView()
        }
    }
    
    public var thumbViewHidden: Bool = false {
        didSet {
            self.thumbView.isHidden = thumbViewHidden
        }
    }
    
    @IBInspectable public var buttonsWithDynamicImages: Bool = false {
        didSet {
            updateView()
        }
    }
    
    @IBInspectable public var itemsWithDynamicColor: Bool = false {
        didSet {
            self.updateView()
        }
    }
    
    
    public func setSegmentedWith<T>(items: T) {
        if let collection = items as? [String] {
            self.buttonTitles = collection
        } else if let collection = items as? [UIImage] {
            self.buttonImages = collection
        } else if let collection = items as? [UIColor] {
            self.buttonColors = collection
        }
    }
    
    public func updateSegmentedWith<T>(items: T) {
        
        self.buttonTitles.removeAll()
        self.buttonImages.removeAll()
        self.buttonColors.removeAll()
        self.thumbView.alpha = 0
        
        self.selectedSegmentIndex = 0
        self.setSegmentedWith(items: items)

        UIView.animate(withDuration: 0.4) {
            self.updateView()
            self.thumbView.alpha = 1
        }
        self.performAction()
    }
    
    private func resetViews() {
        buttons.removeAll()
        subviews.forEach { $0.removeFromSuperview() }
    }
    
    private func updateView() {
        
        resetViews()
        self.clipsToBounds = false
        addSubview(thumbView)
        if itemsWithDynamicColor {
            setButtonsWithDynamicColors()
        } else {
            itemsWithText ? setButtonsWithText() : setButtonsWithImages()
        }
        if fillEqually {
            self.layoutButtonsOnStackView()
        } else {
            _ = self.buttons.map { addSubview($0) }
        }
    }
    
    override public func layoutSubviews() {
        super.layoutSubviews()
        
        layer.cornerRadius = 3
        self.backgroundColor = self.segmentedBackGroundColor
        self.layer.borderWidth = self.customBorderWidth
        self.layer.borderColor = self.customBorderColor.cgColor

        setThumbView()
        guard !fillEqually else { return }
        for (index, btn) in self.buttons.enumerated() {
            btn.frame = setFrameForButtonAt(index: index)
        }
    }
    
    private func setThumbView() {

        let thumbViewHeight = bottomLineThumbView ? MASegmentedControl.bottomLineThumbViewHeight : bounds.height - padding * 2
        let thumbViewWidth = fillEqually ? (bounds.width / CGFloat(buttons.count)) - padding * 2 : bounds.height - padding * 2
        let thumbViewPositionX = padding
        let thumbViewPositionY = bottomLineThumbView ? bounds.height - thumbViewHeight - padding : (bounds.height - thumbViewHeight) / 2
        
        thumbView.frame = CGRect(x: thumbViewPositionX, y: thumbViewPositionY, width: thumbViewWidth, height: thumbViewHeight)
        thumbView.layer.cornerRadius = 5
        thumbView.backgroundColor = thumbViewColor
    }
    
    private func layoutButtonsOnStackView() {
        let sv = UIStackView(arrangedSubviews: buttons)
        sv.axis = .horizontal
        sv.alignment = .fill
        sv.translatesAutoresizingMaskIntoConstraints = false
        sv.distribution = .fillEqually
        addSubview(sv)
        
        NSLayoutConstraint.activate([
            sv.topAnchor.constraint(equalTo: topAnchor),
            sv.bottomAnchor.constraint(equalTo: bottomAnchor),
            sv.trailingAnchor.constraint(equalTo: trailingAnchor),
            sv.leadingAnchor.constraint(equalTo: leadingAnchor)
            ])
    }
    
    //if fillEqually = false
    private func setFrameForButtonAt(index: Int) -> CGRect {
        
        var frame = CGRect.zero
        
        //1 identify the height of each button
        let buttonHeight = (bounds.height - padding * 2)
        //2 set it's height for circle/square look and centered position Y
        let buttonWidth = buttonHeight
        let thumbViewPositionY = (bounds.height - buttonHeight) / 2

        //set first and last elements origin x
        let firstelementPositionX = self.padding
        let lastElemetPositionX = bounds.width - thumbView.frame.width - padding
        // MARK: Start here to modify the items from the second until the one before the last
        //the area where the thumbView is contained
        let thumbViewAreaTotalWidth = bounds.width / CGFloat(buttons.count)
        //startingPoint based on x position multiplier
        let startingPointAtIndex = thumbViewAreaTotalWidth *  CGFloat(index)
        //the remaining space of a selectorArea based on selector width
        let originXForNextItem = (thumbViewAreaTotalWidth - thumbView.bounds.width) / 2
        //dynamically change the origin x of the items between 0 and lastItem
        let selectedStartPositionForNotEquallyFill = startingPointAtIndex + originXForNextItem
        
        if index == 0 {
            frame = CGRect(x: firstelementPositionX, y: thumbViewPositionY, width: buttonWidth, height: buttonHeight)
        } else if index == self.buttons.count - 1 {
            frame = CGRect(x: lastElemetPositionX, y: thumbViewPositionY, width: buttonWidth, height: buttonHeight)
        } else {
            frame = CGRect(x: selectedStartPositionForNotEquallyFill, y: thumbViewPositionY, width: buttonWidth, height: buttonHeight)
        }
        return frame
    }
    
    //called if boolean for text is true
    private func setButtonsWithText() {

        guard !self.buttonTitles.isEmpty else { return }
        
        for buttonTitle in buttonTitles {
            let button = UIButton(type: .system)
            button.setTitle(buttonTitle, for: .normal)
           // setButtonFont(button, fontName: "helveticabold", fontSize: 15, forState: .normal)
            button.titleLabel?.font = UIFont.systemFont(ofSize: 15, weight: .bold)
            button.setTitleColor(textColor, for: .normal)
            button.addTarget(self, action: #selector(buttonTapped(button:)), for: .touchUpInside)
            buttons.append(button)
            //set the one that we want to show as selected by default
        }
        buttons[selectedSegmentIndex].setTitleColor(selectedTextColor, for: .normal)
    }
    
    //called if boolean for text is false
    private func setButtonsWithImages() {
        
        guard !self.buttonImages.isEmpty else { return }

        for buttonImage in self.buttonImages {
            
            var button: UIButton
            if !buttonsWithDynamicImages {
                button = UIButton(type: .system)
                button.tintColor = buttonColorForNormal
            } else {
                button = UIButton(type: .custom)
            }
            button.setImage(buttonImage, for: .normal)
            button.imageEdgeInsets = MASegmentedControl.imageInsets
            button.addTarget(self, action: #selector(buttonTapped(button:)), for: .touchUpInside)
            buttons.append(button)
        }
        if !buttonsWithDynamicImages {
            buttons[selectedSegmentIndex].tintColor = buttonColorForSelected
        }
    }
    
    //called if boolean for dynamic colors in buttons is true
    private func setButtonsWithDynamicColors() {
        
        guard !self.buttonColors.isEmpty else { return }
        
        for btnColor in self.buttonColors {
            let button = UIButton(type: .system)
            button.tintColor = btnColor
            if let image = self.imageForItemWithDynamicColors {
                button.setImage(image, for: .normal)
            }
            button.imageEdgeInsets = MASegmentedControl.imageInsets
            button.addTarget(self, action: #selector(buttonTapped(button:)), for: .touchUpInside)
            buttons.append(button)
        }
    }
}
