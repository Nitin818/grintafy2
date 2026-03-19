//
//  FeedsLiveGameCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 3/4/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import SDWebImage

class FeedsLiveGameCell: UICollectionViewCell {
    @IBOutlet var imgGame: UIImageView!
    @IBOutlet var lblTitleAndTime: UILabel!
    @IBOutlet weak var liveDotView: UIView?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        Timer.scheduledTimer(withTimeInterval: 0.6, repeats: true) { [weak self] (_) in
            self?.runScheduler()
        }
    }
    
    var gameData: DiscoverGameData? {
        didSet {
            lblTitleAndTime.text = ^gameData?.title + "\n" + ^gameData?.time
            imgGame.loadImageWithUrl(with: URL(string: ^gameData?.coverPic?.thumbnail), placeholderImage: UIImage(named: "gameBg"), options: .highPriority) { (_, _, _, _) in }
            imgGame.contentMode = .scaleAspectFill
        }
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
