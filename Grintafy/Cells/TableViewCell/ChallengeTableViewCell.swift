//
//  ChallengeTableViewCell.swift
//  Grintafy
//
//  Created by admin on 23/08/21.
//  Copyright © 2021 com.example. All rights reserved.
//

import UIKit

class ChallengeTableViewCell: UITableViewCell {
    
    @IBOutlet weak var lblSubtitle: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imageViewChallengeBackground: UIImageView!
    @IBOutlet weak var imageViewChallenge: UIImageView!
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewChallenge.image = nil
        imageViewChallengeBackground.image = nil
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    func configureChallengeCell(model:Any?,indexPath:IndexPath?,isFromVoteList:Bool){
        
        guard let data = model as? FeedCategories,let indexPath = indexPath else {
            return
        }
        
        lblTitle.text = data.title
        lblSubtitle.text = isFromVoteList ? "%@ Videos".localizeWithFormat(arguments:(^data.feedForVote?.toString)) :  "Challenge %@".localizeWithFormat(arguments:(^data.label?.toString))
        imageViewChallengeBackground.setImage(^data.image,placeHolderImage: nil)
        imageViewChallenge.setImage(AppMode.isDarkMode ? ^data.darkMode?.inactive : ^data.lightMode?.inactive,placeHolderImage: nil)
        
    }
    
}
