//
//  UIDesigns.swift
//  Grintafy
//
//  Created by Manpreet Sains on 22/03/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import Foundation
import IBAnimatable
import EZSwiftExtensions
import UIKit

class PatternImageView:UIImageView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.alpha = AppMode.isDarkMode ? 0.4 : 0.6
        
    }
    
}

class ViewMarketPlaceHeaderView:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor.clear : #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1)
        
    }
    
}


class ViewDiscoverCards:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
    }
    
}

class ViewDiscoverCards2:AnimatableView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        
    }
    
}

class SeparatorView:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
    }
    
}
class ViewPopupBackground:UIView{
    
    @IBInspectable var cornerR: Int{
        get{
            return 0
        }set{
            
            setCornerRadius(radius: newValue)
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        self.layer.masksToBounds = false
    }
    
    func setCornerRadius(radius:Int){
        
        self.layer.masksToBounds = false
        self.layer.cornerRadius = CGFloat(radius)
//               self.layer.shadowColor = UIColor.black.cgColor
//               self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: self.layer.cornerRadius).cgPath
//               self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0)
//               self.layer.shadowOpacity = 0.5
//               self.layer.shadowRadius = 1.0
        
    }
    
}


class ViewMainBackground:UIView{
    
    @IBInspectable var cornerR: Int{
        get{
            return 0
        }set{
            
            setCornerRadius(radius: newValue)
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : UIColor.colorBGWhite
        self.layer.masksToBounds = false
    }
    
    func setCornerRadius(radius:Int){
        
        self.layer.masksToBounds = false
        self.layer.cornerRadius = CGFloat(radius)
//               self.layer.shadowColor = UIColor.black.cgColor
//               self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: self.layer.cornerRadius).cgPath
//               self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0)
//               self.layer.shadowOpacity = 0.5
//               self.layer.shadowRadius = 1.0
        
    }
    
}



class ViewMainPopupBackground:AnimatableView{
    
    @IBInspectable var cornerR: Int{
        get{
            return 0
        }set{
            
            setCornerRadius(radius: newValue)
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#333333") : #colorLiteral(red: 0.9215686275, green: 0.9215686275, blue: 0.9215686275, alpha: 1)
        self.layer.masksToBounds = false
    }
    
    func setCornerRadius(radius:Int){
        
        self.layer.masksToBounds = false
        self.layer.cornerRadius = CGFloat(radius)
//               self.layer.shadowColor = UIColor.black.cgColor
//               self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: self.layer.cornerRadius).cgPath
//               self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0)
//               self.layer.shadowOpacity = 0.5
//               self.layer.shadowRadius = 1.0
        
    }
    
}


class ViewMainBackgroundLight:UIView{
    
    @IBInspectable var cornerR: Int{
        get{
            return 0
        }set{
            
            setCornerRadius(radius: newValue)
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#222222") : UIColor.colorBGWhite
        self.layer.masksToBounds = false
    }
    
    func setCornerRadius(radius:Int){
        
        self.layer.masksToBounds = false
        self.layer.cornerRadius = CGFloat(radius)
//               self.layer.shadowColor = UIColor.black.cgColor
//               self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: self.layer.cornerRadius).cgPath
//               self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0)
//               self.layer.shadowOpacity = 0.5
//               self.layer.shadowRadius = 1.0
        
    }
    
}



class ViewBottomUnderline:AnimatableView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        
        self.backgroundColor = UIColor.clear
        self.layer.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05).cgColor : UIColor.lightGray.withAlphaComponent(1).cgColor
        
        
        
    }
    
}

class ViewMainHeaderBackground:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = UIColor.color_bg_new
        
    }
    
}

class ViewGreenColor:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
    }
    
}


class HeadingView:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
        
    }
    
}

class HeadingScrollView:UIScrollView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)
        
    }
    
}

class ViewHeadingSeparatorBackground:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : #colorLiteral(red: 0.9019607843, green: 0.9411764706, blue: 0.8666666667, alpha: 1)
        
    }
    
}

class ViewPaymentCardBackground:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#191919") : UIColor.lightGray.withAlphaComponent(0.4)
        self.layer.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05).cgColor : UIColor.lightGray.withAlphaComponent(1).cgColor
    }
    
}


class ViewGrayWhiteBackground:UIView{
    
    @IBInspectable var cornerR: Int{
        get{
            return 0
        }set{
            
            setCornerRadius(radius: newValue)
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        

        self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#222222") : UIColor.white
        
    }
    
    func setCornerRadius(radius:Int){
        
        self.layer.masksToBounds = false
        self.layer.cornerRadius = CGFloat(radius)
//               self.layer.shadowColor = UIColor.black.cgColor
//               self.layer.shadowPath = UIBezierPath(roundedRect: self.bounds, cornerRadius: self.layer.cornerRadius).cgPath
//               self.layer.shadowOffset = CGSize(width: 0.0, height: 3.0)
//               self.layer.shadowOpacity = 0.5
//               self.layer.shadowRadius = 1.0
        
    }
    
}

class LabelRadioTitle:UILabel{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
    }
}

class LabelTitle:UILabel{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.textColor = AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.6) : UIColor.discoverTitleGrayColor
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
        
    }
}

class LabelTitleGreen:UILabel{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        self.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
    }
}

class CustomLabel:UILabel{
    
    @IBInspectable var colorDarkMode:UIColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) {
        didSet{
            commonInit()
        }
    }
    @IBInspectable var colorLightMode:UIColor = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1){
        didSet{
            commonInit()
        }
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.textColor = AppMode.isDarkMode ? colorDarkMode : colorLightMode
        
    }
}

class LabelSubTitle:UILabel{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        self.textColor = AppMode.isDarkMode ? UIColor.colorTooLightGray : UIColor.colorTooLightGray
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
    }
}

class TextFieldCustom:UITextField{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.textAlignment = L102Language.isRTL ? .right : .left
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
    }
    
}

class TextFieldNew:ACFloatingTextfield{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.placeHolderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.selectedPlaceHolderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
    }
    
}

class TextFieldDropDown:AnimatableTextField{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        self.placeHolderColor2 = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.placeholderColor = AppMode.isDarkMode ? UIColor.colorPlaceholderGray : UIColor.colorPlaceholderLightGray
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
    }
    
}


class UIButtonRedText:AnimatableButton{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit() {
        
        self.setTitleColor(UIColor.colorRed, for: .normal)
        
    }
    
}

class UIButtonPicker:AnimatableButton{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new, for: .normal)
        self.tintColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
    
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        self.semanticContentAttribute = L102Language.isRTL ? .forceLeftToRight : .forceRightToLeft
        self.contentHorizontalAlignment = L102Language.isRTL ? .left : .right
        
    }
    
}



class UIButtonDarkColor:AnimatableButton{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? UIColor.color_bg_new : #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1)

    }
    
}

class UIbuttonTitle:UIButton{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.setTitleColor(AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.6) : UIColor.discoverTitleGrayColor, for: .normal)
    }
}

class UIbuttonGreenText:UIButton{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1), for: .normal)
    }
}

class UIButtonGreenColor:AnimatableButton{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

    }
    
}

class UIButtonBorderGreenColor:AnimatableButton{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = UIColor.clear
        self.layer.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.layer.borderWidth = 1

    }
    
}

class CustomUIViewBorder:UIView{

    @IBInspectable var colorDarkMode:UIColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) {
        didSet{
            commonInit()
        }
    }
    @IBInspectable var colorLightMode:UIColor = #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1){
        didSet{
            commonInit()
        }
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = UIColor.clear
        self.layer.borderColor = AppMode.isDarkMode ? colorDarkMode.cgColor : colorLightMode.cgColor
        self.layer.borderWidth = 1

    }
    
}


class UIViewBorderGreenColor:UIView{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = UIColor.clear
        self.layer.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.layer.borderWidth = 1

    }
    
}

class UIButtonCreateGameColor:UIButton{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) : UIColor.black
        
    }
    
}

class UISwitchCustom:UISwitch{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.backgroundColor = UIColor(hexString: "B3B3B3")//AppMode.isDarkMode ? .lightGray : .clear
        self.layer.cornerRadius = 16
        
        if #available(iOS 13.0, *) {
            self.subviews.first?.subviews.first?.backgroundColor = UIColor(hexString: "B3B3B3")
        } else if #available(iOS 12.0, *) {
            self.subviews.first?.subviews.first?.subviews.first?.backgroundColor = .green
        }
        
        self.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

    }
    
}

class UISwitchCustomNew:UISwitch{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.onTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        self.backgroundColor = UIColor(hexString: "#333333")//AppMode.isDarkMode ? .lightGray : .clear
        self.layer.cornerRadius = 16
        
        if #available(iOS 13.0, *) {
            self.subviews.first?.subviews.first?.backgroundColor = UIColor(hexString: "#333333")
        } else if #available(iOS 12.0, *) {
            self.subviews.first?.subviews.first?.subviews.first?.backgroundColor = .green
        }
        
        self.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

    }
    
}

class UISwitchRed:UISwitch{
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        
        self.onTintColor = UIColor.colorRed
        self.backgroundColor = UIColor(hexString: "F03030")//AppMode.isDarkMode ? .lightGray : .clear
        self.layer.cornerRadius = 16
        
        if #available(iOS 13.0, *) {
            self.subviews.first?.subviews.first?.backgroundColor = UIColor(hexString: "F03030")
        } else if #available(iOS 12.0, *) {
            self.subviews.first?.subviews.first?.subviews.first?.backgroundColor = .green
        }
        
        self.semanticContentAttribute = L102Language.isRTL ? .forceRightToLeft : .forceLeftToRight

    }
    
}

class UIImageViewCustom:UIImageView{
    
    @IBInspectable var darkModeImage:UIImage = UIImage(){
        didSet{
            
            if AppMode.isDarkMode{
                
                self.image = darkModeImage
            }
        }
    }
    
    @IBInspectable var lightModeImage:UIImage = UIImage(){
        didSet{
            
            if !AppMode.isDarkMode{
                self.image = lightModeImage
            }
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.image = AppMode.isDarkMode ? darkModeImage : lightModeImage
        
    }
    
}

class UIImageViewRTL:UIImageView{
    
   
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.transform = L102Language.isRTL ? CGAffineTransform(scaleX: -1, y: 1) : CGAffineTransform(scaleX: 1, y: 1)

    }
    
}

class UIbuttonImageView:UIButton{
    
    @IBInspectable var darkModeImage:UIImage = UIImage(){
        didSet{
            
            if AppMode.isDarkMode{
                
                commonInit()
            }
        }
    }
    
    @IBInspectable var lightModeImage:UIImage = UIImage(){
        didSet{
            
            commonInit()
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.setImage(AppMode.isDarkMode ? darkModeImage : lightModeImage, for: .normal) 
        
    }
    
}


@IBDesignable
class DashedLineView : UIView {
    @IBInspectable var perDashLength: CGFloat = 4.0
    @IBInspectable var spaceBetweenDash: CGFloat = 4
    @IBInspectable var dashColor: UIColor = AppMode.isDarkMode ? UIColor(hexString: "#FFFFFF").withAlphaComponent(0.6) : UIColor.discoverTitleGrayColor


    override func draw(_ rect: CGRect) {
        super.draw(rect)
        let  path = UIBezierPath()
        if height > width {
            let  p0 = CGPoint(x: self.bounds.midX, y: self.bounds.minY)
            path.move(to: p0)

            let  p1 = CGPoint(x: self.bounds.midX, y: self.bounds.maxY)
            path.addLine(to: p1)
            path.lineWidth = width

        } else {
            let  p0 = CGPoint(x: self.bounds.minX, y: self.bounds.midY)
            path.move(to: p0)

            let  p1 = CGPoint(x: self.bounds.maxX, y: self.bounds.midY)
            path.addLine(to: p1)
            path.lineWidth = height
        }

        let  dashes: [ CGFloat ] = [ perDashLength, spaceBetweenDash ]
        path.setLineDash(dashes, count: dashes.count, phase: 0.0)

        path.lineCapStyle = .butt
        dashColor.set()
        path.stroke()
    }

    private var width : CGFloat {
        return self.bounds.width
    }

    private var height : CGFloat {
        return self.bounds.height
    }
}


class CustomDashedView: UIView {

    @IBInspectable var dashWidth: CGFloat = 0
    @IBInspectable var dashColor: UIColor = .clear
    @IBInspectable var dashLength: CGFloat = 0
    @IBInspectable var betweenDashesSpace: CGFloat = 0

    var dashBorder: CAShapeLayer?

    override func layoutSubviews() {
        super.layoutSubviews()
        dashBorder?.removeFromSuperlayer()
        let dashBorder = CAShapeLayer()
        dashBorder.lineWidth = dashWidth
        dashBorder.strokeColor = dashColor.cgColor
        dashBorder.lineDashPattern = [dashLength, betweenDashesSpace] as [NSNumber]
        dashBorder.frame = bounds
        dashBorder.fillColor = nil
        if cornerRadiusCustom > 0 {
            dashBorder.path = UIBezierPath(roundedRect: bounds, cornerRadius: cornerRadiusCustom).cgPath
        } else {
            dashBorder.path = UIBezierPath(rect: bounds).cgPath
        }
        layer.addSublayer(dashBorder)
        self.dashBorder = dashBorder
    }
}


@IBDesignable
class UIImageViewWithMask: UIImageView {
    var maskImageView = UIImageView()

    @IBInspectable
    var maskImage: UIImage? {
        didSet {
            maskImageView.image = maskImage
            updateView()
        }
    }

    // This updates mask size when changing device orientation (portrait/landscape)
    override func layoutSubviews() {
        super.layoutSubviews()
        updateView()
    }

    func updateView() {
        if maskImageView.image != nil {
            maskImageView.frame = bounds
            mask = maskImageView
        }
    }
}


class UIButtonSegment:AnimatableButton{
    
    @IBInspectable
    var isSelectedState:Bool = false{
        didSet {
            commonInit()
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        if (isSelectedState){
            self.setTitleColor(UIColor.white, for: .normal)
            self.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        }else{
            self.setTitleColor(AppMode.isDarkMode ? UIColor.white.withAlphaComponent(0.6) : UIColor(hexString: "#8C8C8C"), for: .normal)
            self.backgroundColor = AppMode.isDarkMode ? UIColor(hexString: "#333333") : UIColor(hexString: "#CCCCCC")
        }
        
    }
    
}


class UIbuttonCustomColor:UIButton{
    
    @IBInspectable var darkModeColor:UIColor = #colorLiteral(red: 0.1333333333, green: 0.1333333333, blue: 0.1333333333, alpha: 1){
        didSet{
            
            if AppMode.isDarkMode{
                
                commonInit()
            }
        }
    }
    
    @IBInspectable var lightModeColor:UIColor =  #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1){
        didSet{
            
            commonInit()
        }
    }
    
    @IBInspectable var darkModeIcon:UIImage = UIImage(){
        didSet{
            
            if AppMode.isDarkMode{
                
                commonInit()
            }
        }
    }
    
    @IBInspectable var lightModeIcon:UIImage = UIImage(){
        didSet{
            
            commonInit()
        }
    }
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
//
        self.backgroundColor = AppMode.isDarkMode ? darkModeColor : lightModeColor
        self.setImage(AppMode.isDarkMode ? darkModeIcon : lightModeIcon, for: .normal)

    }
    
}

class AttributedCustomLabel:UILabel{
    
    enum ENUM_SUBSCRIPTION_LABEL:String {
        case dashboard = "dashboard"
        case profileVisit = "profileVisit"
        case common = "common"
    }
    
    @IBInspectable var type:String = "dashboard"{
        didSet{
            
            commonInit()
        }
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        self.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        
        if (L102Language.isRTL){
            
            if (self.textAlignment == .left){
                self.textAlignment = .right
            }else if (textAlignment == .right){
                self.textAlignment = .left
            }
            
        }
        
        var typeCustom = ENUM_SUBSCRIPTION_LABEL(rawValue: type)
        switch (typeCustom){
        case .common:
            
            self.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, this feature is available only for our".localized,"Grintafy Plus".localized], arrColor: [UIColor.white,UIColor(hexString: "#F9C924"),UIColor.white], arrFont: [AppFontName.bold.get(),AppFontName.bold.get(),AppFontName.bold.get()], arrSize: [22,22,22], arrNextLineCheck: [false,false,false])
            
        case .dashboard:
            
            self.setFormattedText(text: "\("Hey Captain, dashboard page is available only for our Grintafy Plus users".localized)", targetSubstring: "Grintafy Plus".localized, color: UIColor.colorGrintafyPlusYellow, font: R.font.circularStdBold(size: 18)!)
            
//            self.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Hey Captain, dashboard page is available only for our Grintafy Plus users".localized,"Upgrade to Grintafy Plus for exclusive access to the Dashboard page and elevate your game.".localized], arrColor: [UIColor.white,UIColor.white], arrFont: [AppFontName.normal.get(),AppFontName.normal.get(),AppFontName.normal.get()], arrSize: [14,12], arrNextLineCheck: [false,true])
            
        case .profileVisit:
            
            self.text = "Are you curious who is viewing your profile? Subscribe now and unlock the users".localized
//            self.attributedText = UtilityFunctions.GetAttributedString(arrStrings: ["Are you curious who is viewing your profile? Subscribe now and unlock the users"], arrColor: [UIColor.white, UIColor(hexString: "#42C95A"),UIColor.white], arrFont: [AppFontName.normal.get(),AppFontName.normal.get(),AppFontName.normal.get()], arrSize: [14,14,14], arrNextLineCheck: [false,false,false])
            
        default:
            break
            
        }
    }
}

class GrintafyPlusGradientLabel:UILabel{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.setGrintafyPlusGradient()
        
    }
    
}


class UIButtonWithImagePremium:UIButton{

    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        self.commonInit()
        
    }
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        self.commonInit()
    }
    
    func commonInit(){
        

        
        
    }
    
}


class UIViewPremiumBoundry:UIView{
    
    override init (frame : CGRect) {
        super.init(frame : frame)
        commonInit()
    }
    
    convenience init () {
        self.init(frame:CGRect.zero)
        commonInit()
    }
    
    required init(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)!
        commonInit()
    }
    
    func commonInit(){
        
        self.backgroundColor = #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        self.layer.borderWidth = 1.0
        self.layer.borderColor = UIColor.colorGrintafyPlusYellow.cgColor
        self.layer.cornerRadius = 4
        self.layer.masksToBounds = false
        self.layer.shadowColor = UIColor(red: 1, green: 0.976, blue: 0.549, alpha: 1).cgColor
        self.layer.shadowOffset = CGSize(width: 0, height: 0)
        self.layer.shadowOpacity = 1
        self.layer.shadowRadius = 4
        
    }
    
}


class ShinyBorderView: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            self?.setupShinyBorder()
        }
        
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        ez.runThisAfterDelay(seconds: 0.1) { [weak self] in
            self?.setupShinyBorder()
        }
    }
    
    private func setupShinyBorder() {
        backgroundColor = .clear
        layer.cornerRadius = 4.0
        layer.shadowOpacity = 1.0
        layer.shadowColor = UIColor.colorGrintafyPlusYellow.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 3.0
        
        let p = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 0, dy: 0),
            cornerRadius: 4.0)
        let hole = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 2, dy: 2),
            cornerRadius: 3.0)
            .reversing()
        p.append(hole)
        layer.shadowPath = p.cgPath
        
        layer.borderWidth = 2.0
        layer.borderColor = UIColor.colorGrintafyPlusYellow.cgColor
    }
}

class ShinyBorderView2: UIButton {
    override init(frame: CGRect) {
        super.init(frame: frame)
    }
    
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    private func setupShinyBorder() {
        backgroundColor = .clear
        layer.cornerRadius = 4.0
        layer.shadowOpacity = 1.0
        layer.shadowColor = UIColor.colorGrintafyPlusYellow.cgColor
        layer.shadowOffset = CGSize(width: 0, height: 0)
        layer.shadowRadius = 3.0
        
        let p = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 0, dy: 0),
            cornerRadius: 4.0)
        let hole = UIBezierPath(
            roundedRect: bounds.insetBy(dx: 2, dy: 2),
            cornerRadius: 3.0)
            .reversing()
        p.append(hole)
        layer.shadowPath = p.cgPath
        
        layer.borderWidth = 2.0
        layer.borderColor = UIColor.colorGrintafyPlusYellow.cgColor
    }
}


@IBDesignable
class PaddedTextField: ACFloatingTextfield {

//      var leftPaddingNew: CGFloat = 0.0
//      var rightPaddingNew: CGFloat = 0.0
//
//      override func draw(_ rect: CGRect) {
//          let insets = UIEdgeInsets(top: 0, left: leftPaddingNew, bottom: 0, right: rightPaddingNew)
//          super.drawText(in: rect.inset(by: insets))
//      }
//
//      override func textRect(forBounds bounds: CGRect) -> CGRect {
//          let insets = UIEdgeInsets(top: 0, left: leftPaddingNew, bottom: 0, right: rightPaddingNew)
//          return bounds.inset(by: insets)
//      }
//
//      override func editingRect(forBounds bounds: CGRect) -> CGRect {
//          let insets = UIEdgeInsets(top: 0, left: leftPaddingNew, bottom: 0, right: rightPaddingNew)
//          return bounds.inset(by: insets)
//      }
}
