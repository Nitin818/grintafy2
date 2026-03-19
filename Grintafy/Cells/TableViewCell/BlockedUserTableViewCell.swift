//
//  BlockedUserTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 02/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit

protocol BlockedUserTableViewCellDelegate {
    
    func actionUnBlockUser(indexPath : IndexPath , userId : String)
}


class BlockedUserTableViewCell: UITableViewCell {

    @IBOutlet weak var lblFullName: UILabel!
    @IBOutlet weak var lblUserName: UILabel!
    @IBOutlet weak var imageUserProfile: GrintafyPlayerCardImageView!
    @IBOutlet weak var btnUnBlock: UIButton!
    
    var selectedIndexPath : IndexPath?
    var userId : String?
    var delegate : BlockedUserTableViewCellDelegate?
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageUserProfile?.imageData = nil
        imageUserProfile?.image = nil
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    
    func configureBlockUserListCell (indexPath : IndexPath , model : BlockedUserListData) {
        
//        btnUnBlock.setTitle(L102Language.isRTL ? "Unblock" : "رفع الحظر", for: .normal)
//        btnUnBlock.titleLabel?.text = L102Language.isRTL ? "Unblock" : "رفع الحظر"
        
        selectedIndexPath = indexPath
        userId = model._id
    
        lblFullName.text = model.fullName
        lblUserName.text =   "@"  + ^model.userName
        imageUserProfile.data = model
        if let img = model.profilePicURL?.thumbnail {
            
            let imgUrl = URL(string : img)
            imageUserProfile?.loadImageWithUrl(with: imgUrl)
            imageUserProfile.shield = model.shield
            imageUserProfile.isFemale = model.isFemale
            
        } else {
            imageUserProfile.shield = model.shield
            imageUserProfile.isFemale = model.isFemale
            imageUserProfile?.image = nil
        }
        
    }

    @IBAction func actionUnblockUser(_ sender: Any) {
        
        let msg = L102Language.isRTL ? "هل تريد بالتأكيد إلغاء حظر هذا اللاعب؟" : "Are you sure you want to unblock this user?".localized

        UtilityFunctions.show(alert: "Confirm".localized , message: msg, buttonText:L102Language.isRTL ? "رفع الحظر" : "Unblock".localized) { [weak self] in
            
            guard let indexPath = self?.selectedIndexPath else {return}
            guard let userId = self?.userId else {return}
            
            self?.delegate?.actionUnBlockUser(indexPath: indexPath, userId: userId)
        }
    }
}
