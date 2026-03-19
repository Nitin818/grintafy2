//
//  LeaderBoardFirstRowTVCell.swift
//  Grintafy
//
//  Created by admin on 26/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class LeaderBoardFirstRowTVCell: UITableViewCell {
    
    
    @IBOutlet weak var imgViewLeaderFirst: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblFirstLeaderName: UILabel!
    @IBOutlet weak var lblFirstLeaderCoin: UILabel!
    @IBOutlet weak var imgViewLeaderFirstClub: UIImageView!
    
    @IBOutlet weak var imgViewLeaderSecond: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblSecondLeaderName: UILabel!
    @IBOutlet weak var lblSecondLeaderCoin: UILabel!
    @IBOutlet weak var imgViewLeaderSecondClub: UIImageView!
    
    @IBOutlet weak var imgViewLeaderThird: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblThirdLeaderName: UILabel!
    @IBOutlet weak var lblThirdLeaderCoin: UILabel!
    @IBOutlet weak var imgViewThirdLeaderFirstClub: UIImageView!
    
    @IBOutlet weak var viewLeaderFisrt: UIView!
    @IBOutlet weak var viewLeaderSecond: UIView!
    @IBOutlet weak var viewLeaderThird: UIView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        
        lblFirstLeaderName?.font = UIFont(name: "CircularStd-BoldItalic", size: 12)
        lblFirstLeaderCoin?.font = UIFont(name: "CircularStd-BoldItalic", size: 15)
        
        
        lblSecondLeaderName?.font = UIFont(name: "CircularStd-BoldItalic", size: 12)
        lblSecondLeaderCoin?.font = UIFont(name: "CircularStd-BoldItalic", size: 15)
        
        
        lblThirdLeaderName?.font = UIFont(name: "CircularStd-BoldItalic", size: 12)
        lblThirdLeaderCoin?.font = UIFont(name: "CircularStd-BoldItalic", size: 15)
        
        
//        imgViewLeaderFirst?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//        imgViewLeaderFirst?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//        imgViewLeaderFirst?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//        
//        imgViewLeaderSecond?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//        imgViewLeaderSecond?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//        imgViewLeaderSecond?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
//        
//        imgViewLeaderThird?.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
//        imgViewLeaderThird?.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
//        imgViewLeaderThird?.backgroundColor = UIColor(r: 0.1529411765, g: 0.1529411765, b: 0.1529411765, a: 1)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func setupCoinsLabel(_ amount: String,label:UILabel) {
        let attachment = NSTextAttachment()
        attachment.image = UIImage(named: "GCoinsLeaderIcon") // 🪙 your image name in Assets

        // Adjust image size
        let imageHeight: CGFloat = label.font.lineHeight
        if let image = attachment.image {
            let ratio = image.size.width / image.size.height
            attachment.bounds = CGRect(
                x: 0,
                y: (label.font.capHeight - imageHeight) / 2,
                width: imageHeight * ratio,
                height: imageHeight
            )
        }

        let imageString = NSAttributedString(attachment: attachment)
        let textString = NSAttributedString(string: "\(amount)")

        let finalString = NSMutableAttributedString()

        // 👉 Check layout direction
        if UIView.userInterfaceLayoutDirection(for: label.semanticContentAttribute) == .rightToLeft {
            // Arabic - put image BEFORE number
            finalString.append(imageString)
            finalString.append(textString)
        } else {
            // English - put image AFTER number
            finalString.append(textString)
            finalString.append(imageString)
        }

        label.attributedText = finalString
        label.textAlignment = .natural
        label.semanticContentAttribute = .forceRightToLeft // or .unspecified if auto
    }
    
    func configure(with topThree: [RankItem]) {

        // First
        if topThree.indices.contains(0) {
            let first = topThree[0]
            viewLeaderFisrt.isHidden = false
            lblFirstLeaderName.text = first.player?.fullName
        //    lblFirstLeaderCoin.text = "\(first.coins ?? 0)"// + "Coins".localized
            setupCoinsLabel("\(first.coins ?? 0)", label: lblFirstLeaderCoin)
            imgViewLeaderFirst?.data = first.player
            
            if let img = first.player?.profilePicURL?.thumbnail {
                imgViewLeaderFirst?.updateProfileImage(img)
            } else {
                imgViewLeaderFirst?.image = first.player?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            imgViewLeaderFirst?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            imgViewLeaderFirst?.shield = first.player?.shield
            imgViewLeaderFirst?.isFemale = first.player?.isFemale ?? false
            
            
            
            
            
            imgViewLeaderFirstClub?.loadImageWithUrl(with: URL(string: first.team?.image ?? ""))
        } else {
            viewLeaderFisrt.isHidden = true
        }

        // Second
        if topThree.indices.contains(1) {
            let second = topThree[1]
            viewLeaderSecond.isHidden = false
            lblSecondLeaderName.text = second.player?.fullName
          //  lblSecondLeaderCoin.text = "\(second.coins ?? 0) " + "Coins".localized
            setupCoinsLabel("\(second.coins ?? 0)", label: lblSecondLeaderCoin)
            imgViewLeaderSecond?.data = second.player
            
            
            if let img = second.player?.profilePicURL?.thumbnail {
                imgViewLeaderSecond?.updateProfileImage(img)
            } else {
                imgViewLeaderSecond?.image = second.player?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            imgViewLeaderSecond?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            imgViewLeaderSecond?.shield = second.player?.shield
            imgViewLeaderSecond?.isFemale = second.player?.isFemale ?? false
            
            
            imgViewLeaderSecondClub?.loadImageWithUrl(with: URL(string: second.team?.image ?? ""))
        } else {
            viewLeaderSecond.isHidden = true
        }

        // Third
        if topThree.indices.contains(2) {
            let third = topThree[2]
            viewLeaderThird.isHidden = false
            lblThirdLeaderName.text = third.player?.fullName
          //  lblThirdLeaderCoin.text = "\(third.coins ?? 0) " + "Coins".localized
            setupCoinsLabel("\(third.coins ?? 0)", label: lblThirdLeaderCoin)
            imgViewLeaderThird?.data = third.player
            
            if let img = third.player?.profilePicURL?.thumbnail {
                imgViewLeaderThird?.updateProfileImage(img)
            } else {
                imgViewLeaderThird?.image = third.player?.isFemale ?? false ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            }
            
            imgViewLeaderThird?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
            
            imgViewLeaderThird?.shield = third.player?.shield
            imgViewLeaderThird?.isFemale = third.player?.isFemale ?? false
            
            
            imgViewThirdLeaderFirstClub?.loadImageWithUrl(with: URL(string: third.team?.image ?? ""))
        } else {
            viewLeaderThird.isHidden = true
        }
    }
}
