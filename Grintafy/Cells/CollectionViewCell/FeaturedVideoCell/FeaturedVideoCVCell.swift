//
//  FeaturedVideoCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 25/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class FeaturedVideoCVCell: UICollectionViewCell {
    
    @IBOutlet weak var lblLive: UILabel!
    @IBOutlet weak var liveView: UIView!
    @IBOutlet weak var lblDuration: UILabel!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var videoThumb: UIImageView!
    @IBOutlet weak var opaqueView: UIView!
    @IBOutlet var imgGame: UIImageView!
    @IBOutlet var lblTitleAndTime: UILabel!
    @IBOutlet weak var liveDotView: UIView?
    @IBOutlet weak var livView: UIView?

    var item:FeaturedVideos?{
        didSet{
            guard let data = item else { return }
            lblDuration.isHidden = true
            livView?.isHidden = item?.isLive == false

            lblTitle.text = ^data.title
            videoThumb.loadImageWithUrl(with: URL(string : ^data.thumbnail), placeholderImage: nil, options: .highPriority, completed: nil)
        }
    }

    var gameData: DiscoverGameData? {
        didSet {
            lblDuration.isHidden = true
            opaqueView.backgroundColor = .clear
            livView?.isHidden = false
            lblTitle.text = ^gameData?.title + "\n" + ^gameData?.time
            videoThumb.loadImageWithUrl(with: URL(string: ^gameData?.coverPic?.thumbnail), placeholderImage: UIImage(named: "gameBg"), options: .highPriority) { (_, _, _, _) in }
            videoThumb.contentMode = .scaleAspectFill
        }
    }

    override func awakeFromNib() {
        super.awakeFromNib()
        
        if L102Language.isRTL{
            lblLive.text =  "مباشر"
        }
        
        Timer.scheduledTimer(withTimeInterval: 0.6, repeats: true) { [weak self] (_) in
            self?.runScheduler()
        }

        opaqueView.layer.cornerRadius = 8
        opaqueView.layer.maskedCorners = [.layerMaxXMaxYCorner,.layerMinXMaxYCorner]
    }

    func runScheduler() {
        let alpha: CGFloat = liveDotView?.alpha == 0 ? 1 : 0
        UIView.animate(withDuration: 0.3) { [weak self] in
            DispatchQueue.main.async {
                self?.liveDotView?.alpha = alpha
            }
        }
    }
}
