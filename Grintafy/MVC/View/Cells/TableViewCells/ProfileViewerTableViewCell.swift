//
//  ProfileViewerTableViewCell.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 27/02/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ProfileViewerTableViewCell: UITableViewCell {

    @IBOutlet weak var lblTimeAgo: LabelRadioTitle!
    @IBOutlet weak var logoGrintafyPlus: UIImageView!
    @IBOutlet weak var lblUserName: LabelRadioTitle!
    @IBOutlet weak var btnLock: UIbuttonImageView!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var imageViewPlayer: GrintafyPlayerCardImageView!
    
    var data:ProfileViewerData?
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        imageViewPlayer.borderLayerColor = #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1)
        imageViewPlayer.imageData = nil
                
        lblUserName.addTapGesture { [weak self] _ in
            
            if (UserSingleton.shared.isGrintafyPlus){
             
                self?.openOtherUserProfile2(userId: ^self?.data?._id)
                
            }else{
                
                let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
                vc.popUpType = .grintafyPlusOrPremiumAccountAlert
                vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.profile_visit
                ez.topMostVC?.present(vc, animated: false)
            }
        }

        
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func didTapLock(_ sender: Any) {
        
        let vc = StoryboardScene.Popups.newPopupsViewController.instantiate()
        vc.popUpType = .grintafyPlusOrPremiumAccountAlert
        vc.popupData = ENUM_GRINTAFY_PLUS_ALERT_TYPE.profile_visit
        ez.topMostVC?.present(vc, animated: false)
        
    }
    
    func configureCell(data:ProfileViewerData?){
        self.data = data
        
//        let inputImage = CIImage(cgImage: (imageViewPlayer.image?.cgImage)!)
//        
//        let filter = CIFilter(name: "CIGaussianBlur")
//        filter?.setValue(inputImage, forKey: "inputImage")
//        filter?.setValue(10, forKey: "inputRadius")
//        let blurred = filter?.outputImage
//        imageViewPlayer.image = UIImage(ciImage: blurred!)
        
//        let inputImage = CIImage(cgImage: (bg.image?.cgImage)!)
//
//        let filter = CIFilter(name: "CIGaussianBlur")
//        filter?.setValue(inputImage, forKey: "inputImage")
//        filter?.setValue(10, forKey: "inputRadius")
//        let blurred = filter?.outputImage
//        bg.image = UIImage(ciImage: blurred!)
        
        
        imageViewPlayer.data = data
        imageViewPlayer.loadImageWithUrl(with: URL(string: ^data?.profilePicURL?.original), placeholderImage: R.image.ic_place_holder(), options: .highPriority, completed: nil)
        
        self.imageViewPlayer?.shield = ^data?.shield
        self.imageViewPlayer?.isFemale = ^data?.isFemale
        
        if (UserSingleton.shared.isGrintafyPlus){
            
            logoGrintafyPlus.isHidden = ^data?.grintafyPlus == false
            lblTitle.text = ^data?.fullName
            lblUserName.text = "@" + ^data?.userName
            lblUserName.isHidden = false
            btnLock.isHidden = true
            btnLock.superview?.isHidden = true
            
        }else{
            
            logoGrintafyPlus.isHidden = true
            lblTitle.text = ^data?.title
            lblUserName.text = ^data?.subTitle
//            lblUserName.isHidden = true
            btnLock.isHidden = false
            btnLock.superview?.isHidden = false
            
        }
        
        getTimeDifference(model: data)
    }
    
    
    func getTimeDifference(model : ProfileViewerData?) {
        
        let date = model?.createdOn?.stringToFullDateFormat()
        let dateInSecond = date?.millisecondsSince1970 // second
        let offset = Double(NSTimeZone.local.secondsFromGMT() * 1000)
        
        
        let now  = Date().millisecondsSince1970
        
        if let date2 = dateInSecond {
            
            let offSet = Int(now - date2 - offset) / 1000
            offsetTimeCalculation (offset : offSet, type : .second)
        }
    }
    
    // func get Time Difference
    
    func offsetTimeCalculation (offset : Int , type : TimeType ) {
        
        switch type {
            
        case .second:
            if (offset < 60 ) {
                
                self.timeSet(time: "LabelTitle.now".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .minute)
            }
        case .minute:
            if (offset < 60 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.m".localized)
            }else {
                
                offsetTimeCalculation(offset: offset/60, type: .hour)
            }
            
        case .hour :
            if (offset < 24) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.h".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/24, type: .day)
            }
            
        case .day:
            if (offset < 30 ) {
                
                self.timeSet(time: offset.toString + " " + "LabelTitle.day".localized)
                
            }else {
                
                offsetTimeCalculation(offset: offset/30, type: .month)
            }
            
//        case .month:
//            self.timeSet(time: offset.toString + " " + "LabelTitle.Month".localized)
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
        
        lblTimeAgo?.text = time
    }
}
