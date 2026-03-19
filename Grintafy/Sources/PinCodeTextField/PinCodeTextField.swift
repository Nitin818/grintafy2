//
//  PinCodeTextField.swift
//  PinCodeTextField
//
//  Created by Alexander Tkachenko on 3/15/17.
//  Copyright © 2017 organization. All rights reserved.
//

import Foundation
import UIKit

@IBDesignable public class PinCodeTextField: UIView {
    
    weak var delegate: PinCodeTextFieldDelegate?
    
    var isRTL = false
    
    //MARK: Customizable from Interface Builder
    @IBInspectable public var underlineWidth: CGFloat = 40
    @IBInspectable public var underlineHSpacing: CGFloat = 10
    @IBInspectable public var underlineVMargin: CGFloat = 0
    @IBInspectable public var characterLimit: Int = 5
    @IBInspectable public var underlineHeight: CGFloat = 3
    @IBInspectable public var placeholderText: String?
    @IBInspectable public var text: String?
    
    @IBInspectable public var fontSize: CGFloat = 14 {
        didSet {
            font = font.withSize(fontSize)
        }
    }
    @IBInspectable public var textColor: UIColor = UIColor.clear 
    @IBInspectable public var placeholderColor: UIColor = UIColor.lightGray
    @IBInspectable public var underlineColor: UIColor = UIColor.darkGray
    @IBInspectable public var secureText: Bool = false
    
    
    //MARK: Customizable from code
    public var keyboardType: UIKeyboardType = UIKeyboardType.asciiCapable
    public var font: UIFont = UIFont.systemFont(ofSize: 14)
    public var allowedCharacterSet: CharacterSet = CharacterSet.alphanumerics
    
    public var isSecureTextEntry: Bool {
        get {
            return secureText
        }
        @objc(setSecureTextEntry:) set {
            secureText = newValue
        }
    }
    lazy var pasteButton:UIButton = {
       
        let button = UIButton()
        return button
        
    }()
    
    //MARK: Private
    fileprivate var labels: [UILabel] = []
    fileprivate var underlines: [UIView] = []
    
    
    //MARK: Init and awake
    override init(frame: CGRect) {
        super.init(frame: frame)
        postInitialize()
    }
    
    public required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
    }
    
    override public func awakeFromNib() {
        super.awakeFromNib()
        if #available(iOS 10.0, *) {
            self.keyboardType = .asciiCapableNumberPad
        } else {
            self.keyboardType = .asciiCapable
        }
        
        self.backgroundColor = UIColor.lightGray
        addPasteGesture()
        postInitialize()
    }
    
    func addPasteGesture(){
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(tapped))
        self.addGestureRecognizer(tapGestureRecognizer)
            
        let longPressRecognizer = UILongPressGestureRecognizer(target: self, action: #selector(longPressed))
        self.addGestureRecognizer(longPressRecognizer)
         
    }
    
    @objc func tapped(sender: UITapGestureRecognizer){
        
        print("tapped")
        
        pasteButton.removeFromSuperview()
        let location = sender.location(in: self)
        if (bounds.contains(location)) {
            if (delegate?.textFieldShouldBeginEditing(self) ?? true) {
                let _ = becomeFirstResponder()
            }
        }
    }

    @objc func longPressed(sender: UILongPressGestureRecognizer) {
        print("longpressed")
        
        if !self.subviews.contains(where: {$0 == pasteButton}){
            
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
            
            let touchPoint = sender.location(in: self)
            //        let DynamicView = butt  UIView(frame: CGRect(x: touchPoint.x, y: touchPoint.y, w: 40, h: 40))
            pasteButton.frame = CGRect(x: touchPoint.x, y: touchPoint.y - 48, w: 60, h: 32)
            pasteButton.backgroundColor = UIColor.black
            pasteButton.titleLabel?.font = UIFont.systemFont(ofSize: 12.0)
            pasteButton.setTitle("Paste", for: .normal)
            pasteButton.layer.cornerRadius = 8
            pasteButton.setTitleColor(UIColor.white, for: .normal)
            pasteButton.addTarget(self, action: #selector(self.actionOTPPaste(sender:)), for: .touchUpInside)

            self.addSubview(pasteButton)
            
        }
        
    }
    
    @objc func actionOTPPaste(sender:UIButton){
        
        pasteButton.removeFromSuperview()
        
        if let string = UIPasteboard.general.string{
            
            debugPrint(string)
            
            if string.isNumber(){
                
                for _ in 0...5{
                    
                    self.deleteBackward()
                    
                }
                
                for (char) in string{
                    
                    self.insertText(char.toString)
                    
                }
                
            }

        }
        
    }
    
    
    
    override public func prepareForInterfaceBuilder() {
        postInitialize()
    }
    
    private func postInitialize() {
        updateView()
    }
    
    //MARK: Overrides
    override public func layoutSubviews() {
        layoutCharactersAndPlaceholders()
        super.layoutSubviews()
    }
    
    override public var canBecomeFirstResponder: Bool {
        return true
    }
    
    override public func becomeFirstResponder() -> Bool {
        delegate?.textFieldDidBeginEditing(self)
        return super.becomeFirstResponder()
    }
    
    override public func resignFirstResponder() -> Bool {
        delegate?.textFieldDidEndEditing(self)
        return super.resignFirstResponder()
    }
    
    //MARK: Private
    fileprivate func updateView() {
        if (needToRecreateUnderlines()) {
            recreateUnderlines()
        }
        if (needToRecreateLabels()) {
            recreateLabels()
        }
        updateLabels()
        setNeedsLayout()
    }
    
    private func needToRecreateUnderlines() -> Bool {
        return characterLimit != underlines.count
    }
    
    private func needToRecreateLabels() -> Bool {
        return characterLimit != labels.count
    }
    
    private func recreateUnderlines() {
        underlines.forEach{ $0.removeFromSuperview() }
        underlines = []
        characterLimit.times {
            let underline = createUnderline()
            underlines.append(underline)
            addSubview(underline)
        }
    }
    
    private func recreateLabels() {
        labels.forEach{ $0.removeFromSuperview() }
        labels = []
        characterLimit.times {
            let label = createLabel()
            labels.append(label)
            addSubview(label)
        }
    }
    

    
    private func updateLabels() {
        
        let textHelper = TextHelper(text: text, placeholder: placeholderText, isSecure: isSecureTextEntry)
        
        for label in labels {
            let index = labels.index(of: label) ?? 0
            let currentCharacter = textHelper.character(atIndex: index)
            label.text = currentCharacter.map { String($0) }
            label.font = font
            let isplaceholder = isPlaceholder(index)
            label.textColor = labelColor(isPlaceholder: isplaceholder)
            
            if isRTL {
                label.transform = CGAffineTransform(scaleX: -1, y: 1)
            }
        }
        
        for (index,underLine) in underlines.enumerated(){
            
            underLine.backgroundColor = index == ^text?.count ? underlineColor : underlineColor
            
        }
        
    }
    
    private func labelColor(isPlaceholder placeholder: Bool) -> UIColor {
        return placeholder ? placeholderColor : textColor
    }
    
    private func isPlaceholder(_ i: Int) -> Bool {
        let inputTextCount = text?.count ?? 0
        return i >= inputTextCount
    }
    
    private func createLabel() -> UILabel {
        
        let label = UILabel(frame: CGRect())
        label.font = font
        label.backgroundColor = UIColor.clear
        label.textAlignment = .center
        return label
        
    }
    
    private func createUnderline() -> UIView {
        let underline = UIView()
        underline.backgroundColor = underlineColor
        return underline
    }
    
    private func layoutCharactersAndPlaceholders() {
        
        let marginsCount = characterLimit - 1
        let totalMarginsWidth = underlineHSpacing * CGFloat(marginsCount)
        let totalUnderlinesWidth = underlineWidth * CGFloat(characterLimit)
        
        var currentLabelX: CGFloat = bounds.width / 2 - (totalUnderlinesWidth + totalMarginsWidth) / 2
        var currentUnderlineX = currentLabelX
        let totalLabelHeight = font.ascender + font.descender
        let underlineY = bounds.height / 2 + totalLabelHeight / 2 + underlineVMargin
        
        underlines.forEach { (item) in
            item.frame = CGRect(x: currentUnderlineX, y: underlineY, width: self.underlineWidth, height: self.underlineHeight)
            currentUnderlineX += self.underlineWidth + self.underlineHSpacing
        }
        
//        underlines.forEachEnumerated({ (index, item) in
//            
//            item.frame = CGRect(x: currentUnderlineX, y: underlineY, width: self.underlineWidth, height: self.underlineHeight)
//            currentUnderlineX += self.underlineWidth + self.underlineHSpacing
//            
//        })
        
        labels.forEach { (item) in
            item.frame = CGRect(x: currentLabelX, y: 0, width: self.underlineWidth, height: self.bounds.height)
            currentLabelX += self.underlineWidth + self.underlineHSpacing
        }
        
//        labels.forEachEnumerated({ (index, item) in
//            item.frame = CGRect(x: currentLabelX, y: 0, width: self.underlineWidth, height: self.bounds.height)
//            currentLabelX += self.underlineWidth + self.underlineHSpacing
//        })
        
    }
    
    //MARK: Touches
    override public func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else {
            return
        }
        let location = touch.location(in: self)
        if (bounds.contains(location)) {
            
            if (delegate?.textFieldShouldBeginEditing(self) ?? true) {
                let _ = becomeFirstResponder()
            }
            
        }
    }
    
    
    //MARK: Text processing
    func canInsertCharacter(_ character: String) -> Bool {
        
        let newText = text.map { $0 + character } ?? character
        let isNewline = character.hasOnlyNewlineSymbols
        let isCharacterMatchingCharacterSet = character.trimmingCharacters(in: allowedCharacterSet).isEmpty
        let isLengthWithinLimit = newText.count <= characterLimit
        return !isNewline && isCharacterMatchingCharacterSet && isLengthWithinLimit
        
    }
}


//MARK: UIKeyInput
extension PinCodeTextField: UIKeyInput {
    public var hasText: Bool {
        if let text = text {
            return !text.isEmpty
        }
        else {
            return false
        }
    }
    
    public func insertText(_ charToInsert: String) {
        if charToInsert.hasOnlyNewlineSymbols {
            if (delegate?.textFieldShouldReturn(self) ?? true) {
                let _ = resignFirstResponder()
            }
        }
        else if canInsertCharacter(charToInsert) {
            let newText = text.map { $0 + charToInsert } ?? charToInsert
            text = newText
            updateView()
            if (newText.count == characterLimit) {
                if (delegate?.textFieldShouldEndEditing(self) ?? true) {
                    let _ = resignFirstResponder()
                }
            }
        }
    }
    
    private func getKeyboardLanguage() -> String? {
        return "en" // here you can choose keyboard any way you need
    }
    
    override public var textInputMode: UITextInputMode? {
        
        if let language = getKeyboardLanguage() {
            for tim in UITextInputMode.activeInputModes {
                if tim.primaryLanguage!.lowercased().contains(language) {
                    return tim
                }
            }
        }
        
        return super.textInputMode
    }
    
    
    
    public func deleteBackward() {
        
        guard hasText else { return }
        text?.removeLast()
        updateView()
        
    }
}

