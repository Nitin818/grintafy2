//
//  ChallengeWinnerTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 10/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ChallengeWinnerTVC: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var labelBestVideo: UILabel!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelPlayerName: UILabel!
    @IBOutlet weak var labelPlayerUserName: UILabel!
    @IBOutlet weak var labelVote: UILabel!
    @IBOutlet weak var buttonBestVideo: UIButton!
    @IBOutlet weak var progressView: MKMagneticProgress!
    @IBOutlet weak var lblVoteCount: UILabel!
    @IBOutlet weak var lblPercentage: UILabel!
    
    // MARK: - Properties
    var watchVideoCallback: (()->Void)?
    var challengeObject:ChallengeModel?
    var object: Feeds? {
        didSet {
            labelPlayerName.text = object?.createdByUserName ?? ""
            labelPlayerUserName.text = object?.userName ?? ""
            imageViewPlayer.data = object
            let totalVote = Int("\(challengeObject?.votes as? CVarArg ?? "0")") ?? 0
            let userVote = object?.challenge?.votes ?? 0
            var votePer = 0
            if userVote > 0 {
                votePer = (userVote/totalVote) * 100
            }
          //  labelVote.text = "\(userVote) \("Votes".localized) \(votePer)%"
            
            progressView?.font = R.font.circularStdBold(size: 24.0)!
            progressView?.titleColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            progressView.percentColor = AppMode.isDarkMode ? UIColor.white : UIColor.black
            
            progressView?.progressShapeColor = (AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1))
            progressView?.backgroundShapeColor = UIColor.white.withAlphaComponent(0.3)
            progressView.orientation = .top
            
            
            var percentage =  String(format:"%.1f", (Float(userVote)/Float(totalVote)) * 100)
            
            
            if totalVote == 0 {
                percentage = "0"
            }
            
            progressView.setProgress(progress: (^percentage.toDouble()/100.0).toCGFloat)
            
            progressView.percentColor = .clear
            lblVoteCount.text = "\(userVote) \("Votes".localized)"

            
            let numberOnly = percentage.replacingOccurrences(of: "%", with: "")
            if let number = Double(numberOnly) {
                let intValue = Int(number.rounded()) // or use Int(number) to truncate
                let formatted = "\(intValue)%"
                print(formatted) // "100%"
                lblPercentage?.text = formatted
            }
            
            

        }
    }

    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        localizationSetup()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
}

// MARK: - Action
extension ChallengeWinnerTVC {
    @IBAction func actionBestVideo(_ sender: UIButton) {
        watchVideoCallback?()
    }
    
}

// MARK: - Custom Methods
extension ChallengeWinnerTVC {
    
    func localizationSetup() {
        labelBestVideo.text = "clubChallenge.bestVideo".localized
        buttonBestVideo.setTitle("clubChallenge.watchBestVideo".localized, for: .normal)
    }
}
