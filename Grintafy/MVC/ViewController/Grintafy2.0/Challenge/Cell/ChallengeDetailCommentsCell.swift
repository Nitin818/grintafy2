//
//  ChallengeDetailCommentsCell.swift
//  Grintafy
//
//  Created by CBL-MacMini on 22/03/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import ActiveLabel
import EZSwiftExtensions

class ChallengeDetailCommentsCell: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewUser: GrintafyPlayerCardImageView!
    @IBOutlet weak var labelComment: ActiveLabel!
    @IBOutlet weak var labelUsername: UILabel!
    @IBOutlet weak var labelTime: UILabel!
    @IBOutlet weak var viewMainImage: UIView!
    @IBOutlet weak var imageViewAttachment: UIImageView!
    @IBOutlet weak var imageViewGiff: UIImageView!
    @IBOutlet weak var imageViewAttachHeightConstraint: NSLayoutConstraint! //150
    
    // MARK: - Properties
    var object: ChallengeDetailCommentsModel?{
        didSet {
            imageViewUser.data = object
            imageViewUser.image = object?.gender == "female" ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            if let imageUrl = object?.userImage, let imgUrl = URL(string: imageUrl) {
                imageViewUser.sd_imageIndicator = SDWebImageActivityIndicator.gray
                imageViewUser.loadImageWithUrl(with: imgUrl, placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
                imageViewUser.shield = Int("\(object?.shield as? CVarArg ?? "0")")
                imageViewUser.isFemale = object?.gender == "female"
            }
            
            viewMainImage?.isHidden = true
            

         /*   if  object?.commentMedia?.original ?? "" != "" {
                imageViewAttachment?.loadImageWithUrl(with: URL(string: object?.commentMedia?.original ?? ""))
                viewMainImage?.isHidden = false
            }*/
            
            if  object?.commentMedia?.original ?? "" != "" {
                if let mediaImageData = object?.commentMedia?.original{
                    if mediaImageData.contains("gif") || mediaImageData.contains("GIF"){
                        imageViewAttachHeightConstraint?.constant = 96
                        imageViewAttachment?.isHidden = true
                        imageViewGiff?.isHidden = false
                        imageViewGiff?.loadImageWithUrl(with: URL(string: object?.commentMedia?.original ?? ""))
                    }else{
                        imageViewAttachment?.loadImageWithUrl(with: URL(string: object?.commentMedia?.original ?? ""))
                        imageViewAttachment?.isHidden = false
                        imageViewGiff?.isHidden = true
                        imageViewAttachHeightConstraint?.constant = 150
                    }
                }
                viewMainImage?.isHidden = false
            }
            
            
            
            labelUsername.text = object?.userName ?? ""
            labelComment.text  = object?.comment ?? ""
            getTimeDifference(model: object)
        }
    }

    // MARK: - View life cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        labelComment.enabledTypes = [.mention, .url,.hashtag]
        labelComment.handleMentionTap { [weak self] (handle) in
            guard let arrTaggUser = self?.object?.tagedUsers  else {return}
            print(arrTaggUser)
            
            for model in arrTaggUser {
            
                let str = handle.replacingOccurrences(of: "@", with: "")

                if str == model.tagedUserName {
                
                    self?.openOtherUserProfile(userId : model.tagedId)
                }
            }
            
            NSLog("User handle \(handle) tapped")
        }
        
        labelComment.handleHashtagTap { [weak self] (handle) in
          
            
            debugPrint("tapped on #tag -",handle)
            
           /* let vc = StoryboardScene.Home2.searchViewController.instantiate()
            vc.searchText = handle
            vc.fromTag = .hash
            ez.topMostVC?.navigationController?.pushViewController(vc, animated: true)*/
            
        }
        
        self.labelComment.handleURLTap { [weak self] (url) in
            self?.openLinkInBrowser(url: url.absoluteString)
        }
        
        
        if L102Language.isRTL {
        
            labelComment.textAlignment = .right
        } else {
        
            labelComment.textAlignment = .left

        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
}

// MARK: - Custom Methods
extension ChallengeDetailCommentsCell {
    
    func getTimeDifference(model : ChallengeDetailCommentsModel?) {
        
        let date = model?.commentedOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    
    func offsetTimeCalculation (offset : Double , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.h".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                self.timeSet(time: Int(offset).toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
            //        case .month:
            //            self.timeSet(time: Int(offset).toString + " " + "LabelTitle.Month".localized)
            //        }
        case .month:
            if offset < 12 {
                self.timeSet(time: "\(Int(offset)) " + "LabelTitle.Month".localized)
            } else {
                offsetTimeCalculation(offset: offset / 12, type: .year)
            }
            
        case .year:
            self.timeSet(time: "\(Int(offset)) " + "LabelTitle.year".localized)
        }
    }
    
    func timeSet(time : String?) {
        
        labelTime.text = time
        labelTime.textAlignment = L102Language.isRTL ? .left : .right
    }
    
    func openLinkInBrowser (url : String) {
        
        var link = "http://"
        
        if url.contains("http") || url.contains("Http") {
            link = url
        } else {
            link.append(url)
        }
        
        guard let url = URL(string: link) else {
            return //be safe
        }
        DispatchQueue.main.async(execute: {
            
            if #available(iOS 10.0, *) {
                UIApplication.shared.open(url, options: [:], completionHandler: nil)
            } else {
                UIApplication.shared.openURL(url)
            }
        })
    }
    
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc =  StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)
        
//        self.delegate?.openOtherUserProfiles(userId: id)
    }
}
