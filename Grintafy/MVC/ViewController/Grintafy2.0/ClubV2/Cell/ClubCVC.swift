//
//  ClubCVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 19/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import ObjectMapper

class ClubCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var labelClubName: UILabel!
    @IBOutlet weak var imageViewClub: UIImageView!
    @IBOutlet weak var labelClubUserName: UILabel!
    
    @IBOutlet weak var innerLogoImageWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var innerLogoImageHeightConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var imgViewRedDot: UIImageView!
    @IBOutlet weak var imgViewPlusIcon: UIImageView!
    @IBOutlet weak var btnPlusIcon: UIButton!
    
    @IBOutlet weak var shieldWidthConstraint: NSLayoutConstraint!
    @IBOutlet weak var shieldHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var imageViewRedDotTopConstraint: NSLayoutConstraint!
    
    // MARK: - Properties
    var object: ClubModel? {
        didSet {
          //  labelClubName.text = object?.clubName ?? ""
            imageViewClub.loadImageWithUrl(with: URL(string: object?.profilePicURL?.thumbnail ?? ""))
         //   labelClubUserName.text = object?.userName ?? ""
        }
    }
    var clouserFollowing:((Int)->())?
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }
    
    @IBAction func btnPlusIconClick(_ sender: UIButton) {
       // let followAction = clubProfileModel?.isfollowing ?? false ? "0" : "1"
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        followFollowingApi(isFollow: "1", otherUserId: object?._id ?? "",selectedIndex: sender.tag)
    }
    
    
    func followFollowingApi(isFollow : String? , otherUserId : String?, selectedIndex:Int) {
        
        APIManager.shared.request(with: HomeEndPoint.followPeople(action: isFollow, playerId: otherUserId, notificationId: nil) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? [String:AnyObject] else {return}
           //     _ = Mapper<UserFollowingDataModel>().map(JSONObject: responses)
                
                let objectFollowing = Mapper<UserFollowingDataModel>().map(JSONObject: responses)
                UserSingleton.shared.loggedInUserWithFollowing = objectFollowing
                
//                var followers =  Int("\(self?.clubProfileModel?.followers as? CVarArg ?? "0")") ?? 0
//                followers = isFollow == "1" ? followers + 1 : followers - 1
//                self?.clubProfileModel?.followers = followers as AnyObject
//                self?.clubProfileModel?.isfollowing = isFollow == "1" ? true : false
                
               // self?.btnPlusIcon.isHidden = true
                self?.clouserFollowing?(selectedIndex)
                
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
}
