//
//  SelectedGroupPlayerCell.swift
//  Grintafy
//
//  Created by sandeep on 16/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol SelectedPlayerCellDelegate: class {
    func didRemovePlayer(player: GroupMember?)
}


class SelectedGroupPlayerCell: UICollectionViewCell {
    
    @IBOutlet weak var imgViewPlayer: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblName: UILabel?
    
    weak var delegate: SelectedPlayerCellDelegate?
    var player: GroupMember? {
        didSet {
            configureCell()
        }
    }
    let disposeBag = DisposeBag()

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imgViewPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)

        }

    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()

        if L102Language.isRTL {
            contentView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgViewPlayer?.image = nil
        self.imgViewPlayer?.imageData = nil
        
    }
    
    func configureCell() {
        imgViewPlayer.data = player
        lblName?.text = player?.fullName
        imgViewPlayer?.image = ^player?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        if let imageUrl = player?.profilePicURL?.thumbnail, let imgUrl = URL(string: imageUrl) {
            imgViewPlayer?.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        }
        imgViewPlayer?.shield = ^player?.shield
        imgViewPlayer?.isFemale = ^player?.isFemale

    }
    
    
    @IBAction func crossBtnClicked(_ sender: Any) {
        delegate?.didRemovePlayer(player: player)
    }
}
