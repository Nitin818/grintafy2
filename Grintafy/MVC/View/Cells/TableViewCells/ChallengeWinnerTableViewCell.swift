//
//  ChallengeWinnerTableViewCell.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/12/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeWinnerTableViewCell: UITableViewCell {
    
    @IBOutlet weak var viewTitle: UIStackView!
    @IBOutlet weak var imageViewBackground: UIImageViewCustom!
    @IBOutlet weak var logoWinner1: UIImageViewCustom!
    @IBOutlet weak var logoWinner2: UIImageViewCustom!
    @IBOutlet weak var imageViewCrown2: UIImageView!
    @IBOutlet weak var imageViewCrown1: UIImageView!
    @IBOutlet weak var progressBarWinner2: MKMagneticProgress!
    @IBOutlet weak var progressBarWinner1: MKMagneticProgress!
    @IBOutlet weak var stackWinner2: UIStackView!
    @IBOutlet weak var stackWinner1: UIStackView!
    @IBOutlet weak var winner2PlayerCard: GrintafyPlayerCard!
    @IBOutlet weak var winner1PlayerCard: GrintafyPlayerCard!
    @IBOutlet weak var btnPlayWinner2Video: UIButton!
    @IBOutlet weak var btnPlayWinner1Video: UIButton!
    @IBOutlet weak var lblWinner2Votes: LabelRadioTitle!
    @IBOutlet weak var lblWinner1Votes: LabelRadioTitle!
    @IBOutlet weak var lblWinner2Category: LabelRadioTitle!
    @IBOutlet weak var lblWinner1Category: LabelRadioTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        
        setTheme()
        
        stackWinner1.isHidden = true
        stackWinner2.isHidden = true
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        progressBarWinner1.setProgress(progress:0,animated: false)
        progressBarWinner2.setProgress(progress:0,animated: false)

    }
    
    func setTheme(){
        
        progressBarWinner2?.font = R.font.circularStdBold(size: 10.0)!
        progressBarWinner2?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressBarWinner2?.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressBarWinner2.orientation = .top
        progressBarWinner2.setProgress(progress:0,animated: false)
        
        progressBarWinner1?.font = R.font.circularStdBold(size: 10.0)!
        progressBarWinner1?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressBarWinner1?.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
        progressBarWinner1.orientation = .top
        progressBarWinner1.setProgress(progress:0,animated: false)
        
        winner2PlayerCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        winner1PlayerCard?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        logoWinner1?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        logoWinner2?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func configureCell(data:WeekWinnerRoot?){
        
        stackWinner1.isHidden = !(^data?.categories?.count > 0)
        stackWinner2.isHidden = !(^data?.categories?.count > 1)
        
        imageViewCrown1.isHidden = stackWinner1.isHidden
        imageViewCrown2.isHidden = stackWinner2.isHidden
        
        lblTitle.text = ^data?.week
        
        self.imageViewCrown1?.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        
        self.imageViewCrown2?.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        
        btnPlayWinner1Video?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_play_winners_dark") : #imageLiteral(resourceName: "ic_play_winners_dark"), for: .normal)
        btnPlayWinner2Video?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_play_winners_dark") : #imageLiteral(resourceName: "ic_play_winners_dark"), for: .normal)
        
        data?.categories?.forEachEnumerated({ offset, element in
            
            if (offset == 0){
                
                self.winner1PlayerCard.updateManOfTheMatchData(userData: element.createdBy, isCheckFemale: false)
                let voteText = ^element.receivedVotes == 1 ? "Vote".localized : "Votes".localized

                self.lblWinner1Votes.text = "\(^element.receivedVotes) \(voteText)"
                self.lblWinner1Category.text = ^element.title
                
          
                if let voteCount = element.receivedVotes , let totalUserVoted = element.totalVotes {

                    var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)

                    if totalUserVoted == 0 {
                        percentage = "0"
                    }


                    self.progressBarWinner1?.progressShapeColor = UIColor.colorRed
                    self.progressBarWinner1.backgroundShapeColor = (UIColor.colorRed).withAlphaComponent(0.3)
                    self.progressBarWinner1.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)

                }
                
                
            }else{
                
                self.winner2PlayerCard.updateManOfTheMatchData(userData: element.createdBy, isCheckFemale: false)
                
                let voteText = ^element.receivedVotes == 1 ? "Vote".localized : "Votes".localized

                self.lblWinner2Votes.text = "\(^element.receivedVotes) \(voteText)"
                self.lblWinner2Category.text = ^element.title
                
               
                if let voteCount = element.receivedVotes , let totalUserVoted = element.totalVotes {

                    var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)

                    if totalUserVoted == 0 {
                        percentage = "0"
                    }


                    self.progressBarWinner2?.progressShapeColor = UIColor.colorRed
                    self.progressBarWinner2.backgroundShapeColor = (UIColor.colorRed).withAlphaComponent(0.3)
                    self.progressBarWinner2.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)

                }
            }
            
        })
        
        
        
    }
    
    func configureTDCWinnerCell(data:WeekWinnerCategoryData?){
        
        guard let data = data else { return }
        
        
        stackWinner1.isHidden = false//!(/data?.categories?.count > 0)
        stackWinner2.isHidden = true
        
        imageViewCrown1.isHidden = stackWinner1.isHidden
        imageViewCrown2.isHidden = stackWinner2.isHidden
        
        lblTitle.text = ^data.winnerTitle
        
        self.imageViewCrown1?.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        
        self.imageViewCrown2?.image = L102Language.isRTL ? (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green_arabic") : #imageLiteral(resourceName: "ic_crown_darkgreen_arabic")) : (AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_crown_green") : #imageLiteral(resourceName: "ic_crown_darkgreen"))
        
        btnPlayWinner1Video?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_play_winners_dark") : #imageLiteral(resourceName: "ic_play_winners_dark"), for: .normal)
        btnPlayWinner2Video?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_play_winners_dark") : #imageLiteral(resourceName: "ic_play_winners_dark"), for: .normal)
        
       
        self.winner1PlayerCard.updateManOfTheMatchData(userData: data.createdBy, isCheckFemale: false)
        let voteText = ^data.receivedVotes == 1 ? "Vote".localized : "Votes".localized

        self.lblWinner1Votes.text = "\(^data.receivedVotes) \(voteText)"
        self.lblWinner1Category.text = ^data.title
        
  
        if let voteCount = data.receivedVotes , let totalUserVoted = data.totalVotes {

            var percentage =  String(format:"%.1f", (Float(voteCount)/Float(totalUserVoted)) * 100)

            if totalUserVoted == 0 {
                percentage = "0"
            }


            self.progressBarWinner1?.progressShapeColor = UIColor.colorRed
            self.progressBarWinner1.backgroundShapeColor = (UIColor.colorRed).withAlphaComponent(0.3)
            self.progressBarWinner1.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat,animated: false)

        }
        
        
        
    }
}
