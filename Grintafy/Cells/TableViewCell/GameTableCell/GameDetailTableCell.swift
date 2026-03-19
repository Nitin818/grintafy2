//
//  GameDetailTableCell.swift
//  Grintafy
//
//  Created by Aseem 14 on 07/09/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
import SDWebImage


protocol GameDetailTableCellDelegate {
    func openChat(indexPath : IndexPath?)
}


class GameDetailTableCell: UITableViewCell {

    @IBOutlet weak var btnPositionCode: UIButton!
    @IBOutlet weak var lblPosition: UILabel!
    
    @IBOutlet weak var imageViewProfile: UIImageView!
    @IBOutlet weak var lblRatingCount: UILabel!
    @IBOutlet weak var viewStarRating: HCSStarRatingView?
    
    @IBOutlet weak var btnMsg: UIButton?
    
    var delegate  : GameDetailTableCellDelegate?
    var selectedIndexPath : IndexPath?
    
    
    
    //MARK: - -----------View Controller LifeCycle----------------
    
    override func awakeFromNib() {
        
        super.awakeFromNib()
        // Initialization code
        
        if L102Language.isRTL {
            viewStarRating?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    //MARK: - Configure GameDetailTableCell
    func configureGameDetailCell (model : JoinedPosition , indexPath : IndexPath?) {
        
        imageViewProfile.image = #imageLiteral(resourceName: "ic_place_holder")
        lblPosition.text = model.userName
        
        selectedIndexPath = indexPath // selected indexPath

    
        btnPositionCode.setTitle(L102Language.isRTL ? model.position?.primary?.codeAr : model.position?.primary?.codeEn ,for: .normal)
//        btnPositionCode.setTitle(/model.position?.getPlayerPositionCode(), for: .normal)
    
        let avgRating = ^model.avgRating?.toFloat()
        lblRatingCount?.text = String(format: "%.0f", ((avgRating) * 20))
        
        viewStarRating?.value = CGFloat(avgRating)
        
        if let img = model.mainImage?.thumbnail {
            let imgUrl = URL(string : img)
            imageViewProfile.loadImageWithUrl(with: imgUrl)
        } else {
            imageViewProfile.image = #imageLiteral(resourceName: "ic_place_holder")
        }
        
        btnMsg?.isHidden = model.userId == UserSingleton.shared.loggedInUser?.data?._id 

    }
    
    func configureGameDetailCellInDetail (position : LanguageHandlerString?) {
        
        btnPositionCode?.backgroundColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        btnPositionCode?.setTitleColor(UIColor.black, for: .normal)
        lblPosition?.text = L102Language.isRTL ? position?.ar : position?.en
        btnPositionCode?.setTitle(L102Language.isRTL ? position?.codeAr : position?.codeEn, for: .normal)
    }
    
    //MARK: - Actionmsg To Player
    @IBAction func actionMsgToPlayer(_ sender: Any) {
        
        self.delegate?.openChat(indexPath: selectedIndexPath)
    }
}
