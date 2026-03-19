//
//  LevelInfoLeaderVC.swift
//  Grintafy
//
//  Created by admin on 30/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class LevelInfoLeaderVC: UIViewController {
    
    @IBOutlet weak var viewBg: UIView!
    @IBOutlet weak var textViewInfo: UITextView!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {[self] in
            viewBg.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        })
        
        viewBg.addTapGesture { tap in
            self.dismiss(animated: true)
        }
        textViewInfo.font = UIFont(name: "CircularStd-Medium", size: 16)
        if L102Language.isRTL{
       //     textViewInfo?.textAlignment = .right
     /*       textViewInfo.text = """
المستويات وعدد الجي كوينز:

• المستوى 1: من 0 – 5,000 جي كوينز

• المستوى 2: من 5,000 – 13,000 جي كوينز

• المستوى 3: من 13,000 – 28,000 جي كوينز

• المستوى 4: من 28,000 – 50,000 جي كوينز

• المستوى 5: من 50,000 – 78,000 جي كوينز

• المستوى 6: من 78,000 – 108,000 جي كوينز

• المستوى 7: من 108,000 – 140,000 جي كوينز
"""*/
            
            
            
            let text = """
المستويات وعدد الجي كوينز:

• المستوى 1: من 0 – 5,000 جي كوينز

• المستوى 2: من 5,000 – 13,000 جي كوينز

• المستوى 3: من 13,000 – 28,000 جي كوينز

• المستوى 4: من 28,000 – 50,000 جي كوينز

• المستوى 5: من 50,000 – 78,000 جي كوينز

• المستوى 6: من 78,000 – 108,000 جي كوينز

• المستوى 7: من 108,000 – 140,000 جي كوينز
"""

            // 1. Create paragraph style for spacing & alignment
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = 6

            // 2. Create attributed string with white color & custom font
            let attributedText = NSMutableAttributedString(
                string: text,
                attributes: [
                    .foregroundColor: UIColor.white,
                    .font: UIFont(name: "CircularStd-Medium", size: 16)!,
                    .paragraphStyle: paragraphStyle
                ]
            )

            // 3. Create coin attachment (icon)
            let coinAttachment = NSTextAttachment()
            coinAttachment.image = UIImage(named: "GCoinsLeaderIcon") // image in Assets
            coinAttachment.bounds = CGRect(x: 0, y: -3, width: 16, height: 16)
            let coinImageString = NSAttributedString(attachment: coinAttachment)

            // 4. Replace "G coins" with 🪙 after header
            let nsString = text as NSString
            let rangeAfterHeader = nsString.range(of: "\n•")
            let startLocation = rangeAfterHeader.location == NSNotFound ? 0 : rangeAfterHeader.location
            let searchRange = NSMakeRange(startLocation, nsString.length - startLocation)

            let regex = try! NSRegularExpression(pattern: "جي كوينز", options: [])
            let matches = regex.matches(in: text, options: [], range: searchRange)

            for match in matches.reversed() {
                attributedText.replaceCharacters(in: match.range, with: coinImageString)
            }

            // 5. Assign final attributed text
            textViewInfo.attributedText = attributedText
            textViewInfo.textAlignment = .right
            textViewInfo.backgroundColor = .clear
            textViewInfo.isEditable = false
            
            
            
            
            
        }else if L102Language.isSpanish{
         /*   textViewInfo.text = """
Progresión de niveles y monedas:

• Nivel 1: 0 – 5,000 G coins

• Nivel 2: 5,000 – 13,000 G coins

• Nivel 3: 13,000 – 28,000 G coins

• Nivel 4: 28,000 – 50,000 G coins

• Nivel 5: 50,000 – 78,000 G coins

• Nivel 6: 78,000 – 108,000 G coins

• Nivel 7: 108,000 – 140,000 G coins
"""*/
            
            let text = """
Progresión de niveles y monedas:

• Nivel 1: 0 – 5,000 G coins

• Nivel 2: 5,000 – 13,000 G coins

• Nivel 3: 13,000 – 28,000 G coins

• Nivel 4: 28,000 – 50,000 G coins

• Nivel 5: 50,000 – 78,000 G coins

• Nivel 6: 78,000 – 108,000 G coins

• Nivel 7: 108,000 – 140,000 G coins
"""

            // 1. Create paragraph style for spacing & alignment
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = 6

            // 2. Create attributed string with white color & custom font
            let attributedText = NSMutableAttributedString(
                string: text,
                attributes: [
                    .foregroundColor: UIColor.white,
                    .font: UIFont(name: "CircularStd-Medium", size: 16)!,
                    .paragraphStyle: paragraphStyle
                ]
            )

            // 3. Create coin attachment (icon)
            let coinAttachment = NSTextAttachment()
            coinAttachment.image = UIImage(named: "GCoinsLeaderIcon") // image in Assets
            coinAttachment.bounds = CGRect(x: 0, y: -3, width: 16, height: 16)
            let coinImageString = NSAttributedString(attachment: coinAttachment)

            // 4. Replace "G coins" with 🪙 after header
            let nsString = text as NSString
            let rangeAfterHeader = nsString.range(of: "\n•")
            let startLocation = rangeAfterHeader.location == NSNotFound ? 0 : rangeAfterHeader.location
            let searchRange = NSMakeRange(startLocation, nsString.length - startLocation)

            let regex = try! NSRegularExpression(pattern: "G coins", options: [])
            let matches = regex.matches(in: text, options: [], range: searchRange)

            for match in matches.reversed() {
                attributedText.replaceCharacters(in: match.range, with: coinImageString)
            }

            // 5. Assign final attributed text
            textViewInfo.attributedText = attributedText
            textViewInfo.textAlignment = .natural
            textViewInfo.backgroundColor = .clear
            textViewInfo.isEditable = false
            
            
            
        }
        else{
          /*  textViewInfo.text = """
Level Progression & Coins:

• Level 1: 0 - 5,000 G coins

• Level 2: 5,000 - 13,000 G coins

• Level 3: 13,000 - 28,000 G coins

• Level 4: 28,000 - 50,000 G coins

• Level 5: 50,000 - 78,000 G coins

• Level 6: 78,000 - 108,000 G coins

• Level 7: 108,000 - 140,000 G coins
"""*/
            let text = """
            Level Progression & Coins:

            • Level 1: 0 - 5,000 G coins
            • Level 2: 5,000 - 13,000 G coins
            • Level 3: 13,000 - 28,000 G coins
            • Level 4: 28,000 - 50,000 G coins
            • Level 5: 50,000 - 78,000 G coins
            • Level 6: 78,000 - 108,000 G coins
            • Level 7: 108,000 - 140,000 G coins
            """

            // 1. Create paragraph style for spacing & alignment
            let paragraphStyle = NSMutableParagraphStyle()
            paragraphStyle.lineSpacing = 6

            // 2. Create attributed string with white color & custom font
            let attributedText = NSMutableAttributedString(
                string: text,
                attributes: [
                    .foregroundColor: UIColor.white,
                    .font: UIFont(name: "CircularStd-Medium", size: 16)!,
                    .paragraphStyle: paragraphStyle
                ]
            )

            // 3. Create coin attachment (icon)
            let coinAttachment = NSTextAttachment()
            coinAttachment.image = UIImage(named: "GCoinsLeaderIcon") // image in Assets
            coinAttachment.bounds = CGRect(x: 0, y: -3, width: 16, height: 16)
            let coinImageString = NSAttributedString(attachment: coinAttachment)

            // 4. Replace "G coins" with 🪙 after header
            let nsString = text as NSString
            let rangeAfterHeader = nsString.range(of: "\n•")
            let startLocation = rangeAfterHeader.location == NSNotFound ? 0 : rangeAfterHeader.location
            let searchRange = NSMakeRange(startLocation, nsString.length - startLocation)

            let regex = try! NSRegularExpression(pattern: "G coins", options: [])
            let matches = regex.matches(in: text, options: [], range: searchRange)

            for match in matches.reversed() {
                attributedText.replaceCharacters(in: match.range, with: coinImageString)
            }

            // 5. Assign final attributed text
            textViewInfo.attributedText = attributedText
            textViewInfo.textAlignment = .natural
            textViewInfo.backgroundColor = .clear
            textViewInfo.isEditable = false
            
            
        }
    }

    @IBAction func crossClicked(_ sender: UIButton) {
        self.dismiss(animated: true)
    }
}
