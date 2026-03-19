//
//  Sidemenu_Shield_Base.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 24/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
import EZSwiftExtensions
class Sidemenu_Shield_Base:UIView{

    @IBOutlet weak var viewVerificationBadge: UIView!
    @IBOutlet weak var stackViewStats: UIStackView!
    @IBOutlet weak var viewStats: UIView!
    @IBOutlet weak var viewShield: UIView!
    @IBOutlet weak var lblName: UILabel!
    @IBOutlet weak var lblUsername: UILabel!
    @IBOutlet weak var lblRating: UILabel!
    @IBOutlet weak var lblPosition: UILabel!
    @IBOutlet weak var lblNationality: UILabel!
    @IBOutlet weak var imageViewClubLogoTile: UIImageView!
    @IBOutlet weak var imageViewPlayer: UIImageViewWithMask!
 
    func setLayout(){
        
       // viewVerificationBadge?.isHidden = UserSingleton.shared.menuModal?.packageEnum == .dreamer
        imageViewPlayer?.contentMode = .scaleAspectFill
//        viewShield?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
//        stackViewStats?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
//        viewStats?.transform = CGAffineTransform(scaleX: L102Language.isRTL ? -1 : 1, y: 1)
        
    }
    
    func enlargeImage(image : URL? , refernceView : UIView) {
        
        //MARK:- Enlarge Image
        var arrImages = [INSPhotoViewable]()
        guard let imgUrl = image else { return }
        let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: nil)
        arrImages.append(img)
        
        
        let currentPhoto = arrImages[0]
        let galleryPreview = INSPhotosViewController(photos:arrImages, initialPhoto: currentPhoto, referenceView: refernceView)
        
        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }
        
        if ez.topMostVC != galleryPreview {
        }
    }
    
    func updateData(model:MenuUserData?){
        
        //viewVerificationBadge?.isHidden = model?.packageEnum == .dreamer
        
        for recognizer in imageViewPlayer.gestureRecognizers ?? [] {
            imageViewPlayer.removeGestureRecognizer(recognizer)
        }
        
        imageViewPlayer.addTapGesture { (_) in
            self.enlargeImage(image: model?.profilePicUrl?.original?.url,
                              refernceView: self.imageViewPlayer)
        }
        
        imageViewPlayer.loadImageWithUrl(with: URL.init(string: model?.profilePicUrl?.thumbnail ?? ""), placeholderImage: ^model?.profilePicUrl?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder"), options: .highPriority) {[weak self] (img, error, cacheType, url) in
            
            
//            self?.imageViewPlayer.image = img
            
        }
        
        lblName.text = ^model?.fullName

        let username = ^model?.userName?.usernameFormat
        lblUsername.text = username
        
        if let playerRating = model?.rating?.toDouble(), let gliveRating = model?.liveRating?.toDouble(), GLiveConstants.isGliveEnabled {
           
            let average = ((playerRating + gliveRating) / 2)
            lblRating?.text = String(format: "%.0f", (^(average) * 20))
            if gliveRating == 0.0{
//                imgOverAllRatingStar?.image = #imageLiteral(resourceName: "ic_star_small")
                lblRating?.text = String(format: "%.0f", (^(playerRating) * 20))
            }
        }
        else {
            
            if (^model?.orgAvgRating != 0 && ^model?.grintafyPlus && (model?.packageEnum == .organizer || model?.packageEnum == .goat)){
                
                let avgRating = (^model?.rating?.toDouble() + ^model?.orgAvgRating)/(2) //if organizer rating have then only get average
                lblRating?.text = String(format: "%.0f", (^(avgRating) * 20))
                

            }else{
                
                let average = model?.rating?.toFloat()
                lblRating?.text = String(format: "%.0f", (^(average) * 20))
            }
        }
        
        let userdata = UserSingleton.shared.loggedInUser?.data
        let cc = userdata?.nationalityCC ?? "SA"
        let country = Country.countryBy(countryCode: cc)
        lblNationality.text = CountryPicker.shared.getCountryObj(country)?.emoji
        
        if let position = model?.position {
            
            lblPosition?.text = L102Language.isRTL ? position.primary?.codeAr ?? Utility.shared.getNotSet(playerId: ^userdata?._id) : position.primary?.codeEn ?? Utility.shared.getNotSet(playerId: ^userdata?._id)
            
        }
        
//        if (lblPosition?.text == Utility.shared.getNotSet(playerId: ^userdata?._id)){
//            lblPosition?.font = R.font.circularStdBook(size: 10)
//        }
        
    }
}
