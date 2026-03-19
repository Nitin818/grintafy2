//
//  ClubChallengeVoteCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubChallengeVoteCVC: UICollectionViewCell {

    // MARK: - Outlets
    @IBOutlet weak var imageViewSubmissionVideo: UIImageView!
    @IBOutlet weak var buttonSelectVideo: UIButton!
    @IBOutlet weak var viewVote: UIView!
    @IBOutlet weak var labelVoteCount: UILabel!
    @IBOutlet weak var labelUsername: UILabel!
    @IBOutlet weak var viewPlay: UIView!
    @IBOutlet weak var viewParent: UIView!
    
    // MARK: - Properties
    var playVideo: (()->Void)?
    var screen: String?
    var comeFrom: Comefrom?
    var object: Feeds? {
        didSet {
            buttonSelectVideo.isHidden = comeFrom == .clubChallengeDetail
            viewPlay.isHidden = comeFrom == .clubChallengeDetail
            labelUsername.text = object?.userName ?? ""
            labelVoteCount.text = screen == "voting" ? "\(object?.challenge?.votes ?? 0) \("Votes".localized)" : ""
            if ^object?.activityImage?.count > 0, let url = object?.activityImage?[0].thumbnail {
                imageViewSubmissionVideo.loadImageWithUrl(with: URL(string: url))
            }
            buttonSelectVideo.isSelected = object?.clubChallengeSubmitVideo == 1
            viewParent.borderColor = object?.clubChallengeSubmitVideo == 1 ? UIColor.colorLightGreen : UIColor.clear
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

}

// MARK: - Action
extension ClubChallengeVoteCVC {
    @IBAction func actionSelectVideo(_ sender: UIButton) {
        playVideo?()
    }
}
