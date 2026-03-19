//
//  NoShowMarkerCell.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 9/18/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

protocol NoShowCellDelegate: class {
    func markNoShow(playerId: String, status: Bool, indexPath: IndexPath, sender: UIButton)
}

class NoShowMarkerCell: UITableViewCell {
    @IBOutlet var imgProfilePic: GrintafyPlayerCardImageView?
    @IBOutlet var lblFullName: UILabel?
    @IBOutlet var lblRating: UILabel?
    @IBOutlet var ratingView: HCSStarRatingView?
    @IBOutlet var lblPosition: UILabel?
    @IBOutlet var btnFlag: UIButton?
//    @IBOutlet weak var vwHeader: UIView!

    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
        imgProfilePic?.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.1764705882, green: 0.1764705882, blue: 0.1764705882, alpha: 1)

        themeService.rx
                
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblFullName?.rx.textColor)!))
            .bind({ $0.editProfileButtonTitleColor }, to: ((lblRating?.rx.textColor)!))
            .bind({ $0.editProfileButtonBackgroundColor }, to: ((lblPosition?.rx.textColor)!))
            
            .disposed(by: self.disposeBag)

    }

    override func prepareForReuse() {
        super.prepareForReuse()
        
        imgProfilePic?.imageData = nil
        imgProfilePic?.image = nil
        
        //imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        setUpTheme()
        if L102Language.isRTL {
            ratingView?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
    var indexPath: IndexPath?
    weak var delegate: NoShowCellDelegate?
    var player: PlayerNoShowInfo? {
        didSet {
            configureCell()
        }
    }
    let disposeBag = DisposeBag()

    func configureCell() {
        guard let player = player else {
            return
        }
        setupFlagButton(isNoShow: ^player.noShow)
        lblFullName?.text = player.playerId?.fullName
        let avgRating = ^player.playerId?.avgRating?.toFloat()
        lblRating?.text = "\(String(format: "%.0f", (^(avgRating) * 20)))"
        
        lblPosition?.text = L102Language.isRTL ? player.playerId?.position?.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^player.playerId?._id) : player.playerId?.position?.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^player.playerId?._id)
        
       
        ratingView?.value = CGFloat(avgRating)
        
        imgProfilePic?.data = player.playerId
        imgProfilePic?.image = R.image.ic_placeholder_B()
        if let thumb =  player.playerId?.profilePicURL?.thumbnail, let thumbUrl = URL(string : thumb) {
            imgProfilePic?.loadImageWithUrl(with: thumbUrl, placeholderImage: R.image.ic_placeholder_B(), options: .highPriority, completed: nil)
        }
        self.imgProfilePic?.shield = ^player.playerId?.shield
        self.imgProfilePic?.isFemale = ^player.playerId?.isFemale

    }
    
    func setupFlagButton(isNoShow: Bool) {
        btnFlag?.setBackgroundColor(isNoShow ? Constants.redColor : .clear, forState: .normal)
        btnFlag?.setTitle(isNoShow ? "No show".localized : "Flag".localized, for: .normal)
        btnFlag?.setTitleColor(isNoShow ? .white : Constants.redColor, for: .normal)
    }
    
    @IBAction func flagBtnAction(_ sender: UIButton) {
        guard let player = player, let playerId = player.playerId?._id, let indexPath = indexPath  else {
            return
        }
        sender.isUserInteractionEnabled = false
        delegate?.markNoShow(playerId: playerId, status: !(^player.noShow), indexPath: indexPath, sender: sender)
    }
}
