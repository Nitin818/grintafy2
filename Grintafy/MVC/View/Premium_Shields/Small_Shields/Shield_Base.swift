//
//  Shield_Base.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 22/03/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import Foundation
import EZSwiftExtensions

class Shield_Base:UIView{
   
    @IBOutlet weak var imageViewPlayer: UIImageViewWithMask!
    
    func loadImage(data:Any?,isChallengeAccepted:Bool=false,openCardProfile:Bool = true) {
        
        for recognizer in imageViewPlayer.gestureRecognizers ?? [] {
            imageViewPlayer.removeGestureRecognizer(recognizer)
        }
        
        imageViewPlayer.contentMode = .scaleAspectFill
        
        if let data = data as? TeamMember{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? SenderData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? CommentList{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.userId)
            })
            
            let placeHolderImage = ^data.userIdObject?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.userIdObject?.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.userIdObject?.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.userImage{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? LiveComment{
            
//            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
//                self?.openOtherUserProfile(userId: data._id)
//            })
            
            let placeHolderImage = data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? ChatMessage{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.senderId?._id ?? data.senderId2)
            })
            
            let placeHolderImage = ^data.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.senderId?.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.senderId?.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? UserData1{
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherClubUserProfile(userId: data.id)
            })
            
            let placeHolderImage = ^data.profilePicURL?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
        } else if let data = data as? UserDetails{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? RatePlayerData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? SearchToInviteData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? UserList{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? Feeds{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                    if data.clubAccount ?? false {
                      self?.openOtherClubProfile(userId: data.createdById)
                    } else {
                      if isChallengeAccepted {
                        if data.feedType != "Challenge" {
                          self?.openOtherUserProfile(userId: data.challengeUser?.first ?? "")
                        }
                      } else {
                        self?.openOtherUserProfile(userId: data.createdById)
                      }
                    }
                  })

            if isChallengeAccepted {
                var placeHolderImage = ^data.isChallengerFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                if (data.feedType == "Challenge" ||  data.feedType == "challenge") {
                    placeHolderImage = UIImage(named:  ^data.isChallengerFemale ? "QuestionMark_placeholder_red" : "QuestionMark_placeholder")
                    if data.challengeType == "allPlayer" {
                        placeHolderImage = UIImage(named:  ^data.isFemale ? "QuestionMark_placeholder_red" : "QuestionMark_placeholder")
                    }
                }

                imageViewPlayer.image = placeHolderImage
                imageViewPlayer.backgroundColor = UIColor.appColor333333
                if let url = data.acceptedByImage?.thumbnail{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }else if let url = data.acceptedByImage?.original{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }
            } else {
                let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
                imageViewPlayer.image = placeHolderImage
                if let url = data.createdByimage?.thumbnail{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }else if let url = data.createdByimage?.original{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }
            }
            
        }else if let data = data as? FollowerFollowingData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? PlayerIdData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? RatedBy{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? JoinedPeopleProfilePicURL{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.id != nil && data.id != ""{
                    self?.openOtherUserProfile(userId: data.id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            
            if data.questionMarkShield == true{
                let placeHolderImage1 = ^data.isFemale ? UIImage(named: "ic_question") : UIImage(named: "ic_question")
                imageViewPlayer.image = placeHolderImage1

            }else{
                imageViewPlayer.image = placeHolderImage
            }
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? BlockedUserListData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? PlayerData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? JoinedPosition{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.mainImage?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.mainImage?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? ProfileData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
//                if data.isDeleted != true{
//                    self?.openOtherUserProfile(userId: data._id)
//                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicUrl?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicUrl?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? NotificationItem{
            let placeHolderImage =  UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.senderImage{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
        }
        else if let data = data as? Voter{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? GroupMember{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? VoteFeed{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.createdById)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.createdByimage?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.createdByimage?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? ManOfMatchListingData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePic?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePic?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? String{
            
            imageViewPlayer.image = #imageLiteral(resourceName: "ic_place_holder")
            imageViewPlayer.loadImageWithUrl(with: URL(string: data))
            
        }else if let data = data as? ProfileViewerData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if UserSingleton.shared.isGrintafyPlus{
                    
                    self?.openOtherUserProfile(userId: data._id)
                    
                }else{
                    
                    let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                    vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                    vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.profileViewsImageClick
                    ez.topMostVC?.present(vc, animated: false)
                    
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = UserSingleton.shared.isGrintafyPlus ? placeHolderImage : placeHolderImage?.blurImage()
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url)) { image, error, type, url in
                    
                    
                    self.imageViewPlayer.image = UserSingleton.shared.isGrintafyPlus ? image : image?.blurImage()
                    
                }
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url)) { image, error, type, url in
                    
                    self.imageViewPlayer.image = UserSingleton.shared.isGrintafyPlus ? image : image?.blurImage()
                    
                }
                
            }
            
            
            
        }else if let data = data as? PlayerLoginData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if data.isDeleted != true{
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? RatedTo{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? PlayerId{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage =  UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }
        else if let data = data as? GameDetailData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.createdById)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.creatorImage?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.creatorImage?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? LiveGameData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.createdBy?.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.createdBy?.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        }else if let data = data as? NotificationListModel{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.senderId?._id)
            })
            
            let placeHolderImage = ^data.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if (^data.isShowFieldDetail){
                if let url = data.groundId?.mainImage?.thumbnail{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }
            }else{
                if let url = data.senderId?.profilePicURL?.thumbnail{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }
            }
            
        }else if let data = data as? ManualImageData{

//            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
//                self?.openOtherUserProfile(userId: data._id)
//            })
            
           imageViewPlayer.image = data.image
            
//            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
//            imageViewPlayer.image = placeHolderImage
//            
        }else if let data = data as? ChatMessages{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.senderId?._id)
            })
            
            let placeHolderImage = ^data.senderId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.senderId?.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.senderId?.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
        }else if let data = data as? ChatLogData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
        }else if let data = data as? CreatedBy{
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                if openCardProfile == false{
                    return
                }
                if ^data.clubAccount {
                    self?.openOtherClubProfile(userId: data._id)
                } else {
                    self?.openOtherUserProfile(userId: data._id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            } else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
            
        }else if let data = data as? CampData{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.clubId?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.clubId?.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            } else if let url = data.clubId?.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
            
        }else if let data = data as? Team{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
             //   self?.openOtherUserProfile(userId: data.id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.image{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            } else if let url = data.image{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
            
        }
        else if let data = data as? GroupInfo{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
             //   self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            if data.groupImage?.thumbnail != ""{
                if let url = data.groupImage?.thumbnail{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                } else if let url = data.groupImage?.original{
                    imageViewPlayer.loadImageWithUrl(with: URL(string: url))
                }
            }
            
        }else if let data = data as? GameId{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                let checkGameGroup = UserDefaults.standard.value(forKey: "checkGameGroup") as? Bool
                if checkGameGroup != true{
                    self?.openOtherUserProfile(userId: data.id)
                }
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.coverPic?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            } else if let url = data.coverPic?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
            
        }else if let data = data as? ChallengeDetailCommentsModel{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data.userId)

            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            

            if let url = data.userImage {
                 imageViewPlayer.loadImageWithUrl(with: URL(string: url))
             }
            
        }else if let data = data as? ManOfMatchDetail{
            
            imageViewPlayer?.addTapGesture(action: { [weak self] (gesture) in
                self?.openOtherUserProfile(userId: data._id)
            })
            
            let placeHolderImage = ^data.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
            imageViewPlayer.image = placeHolderImage
            
            if let url = data.profilePicURL?.thumbnail{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            } else if let url = data.profilePicURL?.original{
                imageViewPlayer.loadImageWithUrl(with: URL(string: url))
            }
            
        } else if let data = data as? UIImage{
            imageViewPlayer.image = data
        }
        
    }
    
    func openOtherClubProfile(userId : String?){
     /*   guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
       
        let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
        vc.clubId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.presentVC(navigationController)*/
        
//        self.delegate?.openOtherUserProfiles(userId: id)
        
        
        guard let id = userId else { return }

        let vc = StoryboardScene.ClubV2.clubProfileVc.instantiate()
        vc.clubId = id
        vc.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.pushVC(vc)   // ⬅️ Push only the viewcontroller
        
    }
    
    
 /*   func openOtherUserProfile(userId : String?){
        NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)

        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

    //    ez.topMostVC?.presentVC(navigationController)
        ez.topMostVC?.pushVC(navigationController)
        
//        self.delegate?.openOtherUserProfiles(userId: id)
    }*/
    
    func openOtherUserProfile(userId: String?) {
        NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)

        guard let id = userId else { return }

        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.pushVC(vc)   // ⬅️ Push only the viewcontroller
    }
    
    func openOtherClubUserProfile(userId : String?){
      /*  NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)

        guard let id = userId else {return}
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.clubPredict = true
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen

      //  ez.topMostVC?.presentVC(navigationController)
        ez.topMostVC?.pushVC(navigationController)
//        self.delegate?.openOtherUserProfiles(userId: id)*/
        
        NotificationCenter.default.post(name: Notification.Name("NotificationPausePlayer"), object: nil)

        guard let id = userId else { return }

        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen

        ez.topMostVC?.pushVC(vc)   // ⬅️ Push only the viewcontroller
    }
}
