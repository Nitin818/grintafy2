//
//  SearchFeedCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/16/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class SearchFeedCell: UICollectionViewCell {
    
    @IBOutlet var imgBg: UIImageView!
    @IBOutlet var imgVideoIcon: UIImageView!
    @IBOutlet var btnTeamAGoals: RoundButton!
    @IBOutlet var btnTeamBGoals: RoundButton!
    @IBOutlet var lblGoalsValue: UILabel!
    @IBOutlet var lblGoalsTitle: UILabel!
    @IBOutlet var lblAssistValue: UILabel!
    @IBOutlet var lblAssistTitle: UILabel!
    @IBOutlet var lblNutmegsValue: UILabel!
    @IBOutlet var lblNutmegsTitle: UILabel!
    @IBOutlet var constraintSeparatorWidth: NSLayoutConstraint!
    @IBOutlet var constraintSeparatorHeight: NSLayoutConstraint!
    @IBOutlet var stackViewGoals: UIStackView!
    @IBOutlet var subViewScoreCards: UIView!
    @IBOutlet var stackViewScoreStats: UIStackView!
    @IBOutlet var constraintStatsDistance: NSLayoutConstraint!
    @IBOutlet var lblGameTitle: UILabel!
    @IBOutlet var lblGameDateTime: UILabel!
    @IBOutlet var subviewGameDetails: UIView!
    
    var isLargeCell: Bool {
        return self.frame.size.width > UIScreen.main.bounds.size.width/2
    }
    
    var feed: SearchFeed? {
        didSet {
            configureCell()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        lblGameTitle.textAlignment = L102Language.isRTL ? .right : .left
        lblGameDateTime.textAlignment = L102Language.isRTL ? .right : .left
    }
    
    private func configureCell() {
        configureSubViewSize()
        
        
        guard let type = FeedType(rawValue: ^feed?.type) else { return }
        subviewGameDetails.isHidden = type != .game
        
        switch type {
        case .camp:
            setImage(thumbnail: ^feed?.images?.coverPic, original: ^feed?.images?.coverPic, isVideo: false)
            imgVideoIcon.image = UIImage(named: "camp_light")

        case .post:
            let isVideo = (^feed?.feedType == "Media") && (^feed?.activityImage?.first?.mediaType == "Video")
            setImage(thumbnail: feed?.activityImage?.first?.thumbnail, original: feed?.activityImage?.first?.original, isVideo: isVideo)
            if ^feed?.feedType == "ScoreCard" {
                btnTeamAGoals.setTitle(^feed?.scoreCard?.myTeam?.toString, for: .normal)
                btnTeamBGoals.setTitle(^feed?.scoreCard?.opponent?.toString, for: .normal)
                lblGoalsValue.text = "\(^feed?.scoreCard?.goals)"
                lblAssistValue.text = "\(^feed?.scoreCard?.assists)"
                lblNutmegsValue.text = "\(^feed?.scoreCard?.nutmegs)"
            }
            imgVideoIcon.image = isVideo ? R.image.ic_video_s() : ((^feed?.feedType == "Media") ? R.image.ic_feed_img() : nil)
            
        case .game:
            let date = feed?.date?.miliSecondToDateStringWithLocale(format: "dd MMM" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            let dayName = feed?.date?.miliSecondToDateStringWithLocale(format: "EEEE" , locale :L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
            if L102Language.isRTL {
                lblGameDateTime.text = ^date  +  " · "  + "\u{200E}" + ^feed?.time  +  " · " + ^dayName
            } else {
                lblGameDateTime.text = ^date  +  " · "   + ^feed?.time + " · " +  ^dayName
            }
            lblGameTitle.text = feed?.title
            imgBg.image = UIImage(named: "gameBg")
            imgVideoIcon.image = R.image.ic_mygames_wt_s()
            imgBg.loadImageWithUrl(with: URL(string : ^feed?.coverPic?.thumbnail), placeholderImage: UIImage(named: "gameBg"), options: .highPriority, completed: { [weak self] (image, error, cache, url) in
                self?.imgBg?.loadImageWithUrl(with: URL(string : ^self?.feed?.coverPic?.original), placeholderImage: (image == nil ? UIImage(named: "gameBg") : image) , options: .highPriority, completed: nil)
            })
            
        case .field:
            setImage(thumbnail: feed?.mainImage?.thumbnail, original: feed?.mainImage?.original, isVideo: false)
            imgVideoIcon.image = R.image.ic_field_s()
            
        case .player:
            setImage(thumbnail: feed?.profilePicURL?.thumbnail, original: feed?.profilePicURL?.original, isVideo: false)
            imgVideoIcon.image = R.image.ic_profile_search()
            
        }
    }
    
    private func setImage(thumbnail: String?, original: String?, isVideo: Bool) {
        
        if let imageUrlOrg = original , let imageThumb = thumbnail {
            
            if  isVideo {
                imgBg.loadImageWithUrl(with: URL(string: imageThumb))
                
            } else {
                imgBg.loadImageWithUrl(with: URL(string: imageThumb))
                imgBg.loadImageWithUrl(with: URL(string: imageUrlOrg))
            }
        } else {
            imgBg.image = nil
        }
    }
    
    private func configureSubViewSize() {
        
        subViewScoreCards.isHidden = ^feed?.feedType != "ScoreCard"
        
        btnTeamAGoals.titleLabel?.font =  UIFont(name: AppFontName.black.get(), size: isLargeCell ? 24.0 : 12.0)
        btnTeamBGoals.titleLabel?.font =  UIFont(name: AppFontName.black.get(), size: isLargeCell ? 24.0 : 12.0)
        
        let insetValue: CGFloat = isLargeCell ? 16.0 : 8.0
        
        btnTeamAGoals.contentEdgeInsets = UIEdgeInsets(top: insetValue, left: insetValue, bottom: insetValue, right: insetValue)
        btnTeamBGoals.contentEdgeInsets = UIEdgeInsets(top: insetValue, left: insetValue, bottom: insetValue, right: insetValue)
        
        lblGoalsValue.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 24.0 : 12.0)
        lblAssistValue.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 24.0 : 12.0)
        lblNutmegsValue.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 24.0 : 12.0)
        lblGameTitle.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 16.0 : 12.0)
        lblGameDateTime.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 14.0 : 10.0)
        
        lblGoalsTitle.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 12.0 : 6.0)
        lblAssistTitle.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 12.0 : 6.0)
        lblNutmegsTitle.font = UIFont(name: AppFontName.black.get(), size: isLargeCell ? 12.0 : 6.0)
        
        stackViewGoals.spacing = isLargeCell ? 8.0 : 4.0
        constraintSeparatorWidth.constant = isLargeCell ? 16.0 : 8.0
        constraintSeparatorHeight.constant = isLargeCell ? 2.0 : 1.0
        stackViewScoreStats.spacing = isLargeCell ? 24.0 : 10.0
        constraintStatsDistance.constant = isLargeCell ? 30.0 : 15.0
    }
}
