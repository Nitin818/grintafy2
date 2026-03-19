//
//  ClubPostCVC.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit

class ClubPostCVC: UICollectionViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var imageViewPost: UIImageView!
    @IBOutlet weak var labelView: UILabel!
    @IBOutlet weak var labelLikes: UILabel!
    @IBOutlet weak var labelComments: UILabel!
    @IBOutlet weak var labelDay: UILabel!
    @IBOutlet weak var viewOptions: UIStackView!
    @IBOutlet weak var imageViewLike: UIImageView!
    @IBOutlet weak var viewChallenge: UIView!
    @IBOutlet weak var lblChallengeTxt: UILabel!
    @IBOutlet weak var imgCrownIcon: UIImageView!
    
    // MARK: - Properties
    var likeCallBack: (()->Void)?
    var commentCallBack: (()->Void)?
    
    var object: Feeds? {
        didSet {
            if object?.feedType == "Result" || object?.feedType == "Challenge" || object?.feedType == "acceptChallenge" {
                viewChallenge?.isHidden = false
            }else{
                if let challenge = object?.challenge{
                    if let count = challenge.idV2?.count{
                        if count != 0 {
                            viewChallenge?.isHidden = false
                        }else{
                            viewChallenge?.isHidden = true
                        }
                    }
                    
                    if object?.challenge?.winner == true {
                        imgCrownIcon.isHidden = false
                    } else {
                        imgCrownIcon?.isHidden = true
                    }
                    
                }else{
                    imgCrownIcon?.isHidden = true
                    viewChallenge?.isHidden = true
                }
             
            }
            labelView?.text = object?.viewsNo?.roundedWithAbbreviations
            labelLikes.text = object?.likes?.toString
            labelComments.text = object?.comments?.toString
            if ^object?.activityImage?.count > 0, let url = object?.activityImage?[0].thumbnail {
                imageViewPost.loadImageWithUrl(with: URL(string: url))
            }
            lblChallengeTxt?.text = "Challenge".localized
            let imageLike = ^object?.isLikedPost ?  "ic_liked_fields_menu-2" : "ic_clubpostlike_v2"
            imageViewLike.image = UIImage(named: imageLike)
            getTimeDifference(createdOn: object?.createdOn)
            
        }
    }
    
    var objectGallery: GalleryData? {
        didSet {
            viewOptions.isHidden = true
            if ^objectGallery?.media?.count > 0, let url = objectGallery?.media?[0].image {
                imageViewPost.loadImageWithUrl(with: URL(string: url))
            }
            getTimeDifference(createdOn: objectGallery?.createdOn)
        }
    }

    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
    }

 
}

// MARK: - Custom Methods

extension ClubPostCVC {
    
    func getTimeDifference(createdOn : String?) {
        
        let date = createdOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        let now  = Date().millisecondsSince1970
        labelDay.text = ""
        if let date2 = dateInSecond {
            
            let offSet = Double(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    // func get Time Difference
    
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
        labelDay.text = time

    }
    
}

// MARK: - Action

extension ClubPostCVC {
    @IBAction func actionLike(_ sender: UIButton) {
        likeCallBack?()
    }
    
    @IBAction func actionComment(_ sender: UIButton) {
        commentCallBack?()
    }
}
