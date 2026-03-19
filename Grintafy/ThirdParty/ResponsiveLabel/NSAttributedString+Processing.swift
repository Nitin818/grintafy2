//
//  NSAttributedString+Processing.swift
//  SwiftResponsiveLabel
//
//  Created by Susmita Horrow on 01/03/16.
//  Copyright © 2016 hsusmita.com. All rights reserved.
//

import Foundation
import UIKit

public let RLTapResponderAttributeName = "TapResponder"
public let RLHighlightedForegroundColorAttributeName = "HighlightedForegroundColor"
public let RLHighlightedBackgroundColorAttributeName = "HighlightedBackgroundColor"
public let RLBackgroundCornerRadius = "HighlightedBackgroundCornerRadius"
public let RLHighlightedAttributesDictionary = "HighlightedAttributes"

open class PatternTapResponder {
	let action: (String) -> Void
	
	public init(currentAction: @escaping (_ tappedString: String) -> (Void)) {
		action = currentAction
	}
	
	open func perform(_ string: String) {
		action(string)
	}
}

extension NSAttributedString {
    
    static func withTextAndIcon(text: String,
                                    icon: String,
                                    textFont: UIFont,
                                    iconSize: CGFloat,
                                    textColor: UIColor,
                                    textLast: String) -> NSAttributedString {
            
            let attributedText = NSMutableAttributedString()
            
            let textAttributes: [NSAttributedString.Key: Any] = [
                .font: textFont,
                .foregroundColor: textColor
            ]
            
            let iconAttributes: [NSAttributedString.Key: Any] = [
                .font: UIFont(name: "saudi_riyal", size: iconSize) ?? UIFont.systemFont(ofSize: iconSize),
                .foregroundColor: textColor
            ]
            
            attributedText.append(NSAttributedString(string: text, attributes: textAttributes))
            attributedText.append(NSAttributedString(string: icon, attributes: iconAttributes))
            attributedText.append(NSAttributedString(string: textLast, attributes: textAttributes))
        
            return attributedText
        }
	
	func sizeOfText() -> CGSize {
		var range = NSMakeRange(NSNotFound, 0)
		let fontAttributes = self.attributes(at: 0, longestEffectiveRange: &range,
		in: NSRange(location: 0, length: self.length))
        return (self.string as NSString).size(withAttributes: fontAttributes)
	}
	
	func isNewLinePresent() -> Bool {
		let newLineRange = self.string.rangeOfCharacter(from: CharacterSet.newlines)
		return newLineRange?.lowerBound != newLineRange?.upperBound
	}

	/**
	Setup paragraph alignement properly.
	Interface builder applies line break style to the attributed string. This makes text container break at first line of text. So we need to set the line break to wrapping.
	IB only allows a single paragraph so getting the style of the first character is fine.
	*/
	func wordWrappedAttributedString() -> NSAttributedString {
		var processedString = self
		if (self.string.count > 0) {
			let rangePointer: NSRangePointer? = nil
            if let paragraphStyle: NSParagraphStyle =  self.attribute(NSAttributedString.Key.paragraphStyle, at: 0, effectiveRange: rangePointer) as? NSParagraphStyle,
				let mutableParagraphStyle = paragraphStyle.mutableCopy() as? NSMutableParagraphStyle {

				// Remove the line breaks
				mutableParagraphStyle.lineBreakMode = .byWordWrapping

				// Apply new style
				let restyled = NSMutableAttributedString(attributedString: self)
                restyled.addAttribute(NSAttributedString.Key.paragraphStyle, value: mutableParagraphStyle, range: NSMakeRange(0, restyled.length))
				processedString = restyled
			}
		}
		return processedString
	}
}
