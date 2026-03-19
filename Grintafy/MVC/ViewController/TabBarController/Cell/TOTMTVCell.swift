//
//  TOTMTVCell.swift
//  Grintafy
//
//  Created by admin on 10/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import SDWebImage
import EZSwiftExtensions

class TOTMTVCell: UITableViewCell {

    @IBOutlet weak var lblTotmTxt: UILabel!
    @IBOutlet var imgGK: GrintafyPlayerCardImageView!
    @IBOutlet var imgCB1: GrintafyPlayerCardImageView!
    @IBOutlet var imgCB2: GrintafyPlayerCardImageView!
    @IBOutlet var imgLB: GrintafyPlayerCardImageView!
    @IBOutlet var imgRB: GrintafyPlayerCardImageView!
    @IBOutlet var imgCDM: GrintafyPlayerCardImageView!
    @IBOutlet var imgLW: GrintafyPlayerCardImageView!
    @IBOutlet var imgRAM: GrintafyPlayerCardImageView!
    @IBOutlet var imgRW: GrintafyPlayerCardImageView!
    @IBOutlet var imgST1: GrintafyPlayerCardImageView!
    @IBOutlet var imgST2: GrintafyPlayerCardImageView!
    
    var data:DiscoverTabData?{
        didSet{
           // setUpPlayers()
        }
        
    }
    
    var selectedAgeGroup = [Int]()
    var typeTow = "TOTM"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        addTapGesturesOnImages()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    
    func setUpPlayers() {
        if let player = playersFor(position: .gk)?.first {
            
            imgGK.data = player
            setPlayerImage(imgView: imgGK, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgGK.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgGK)
            self.imgGK?.shield = ^player.shield
            self.imgGK?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgGK.isHidden = true
//            }else{
//                imgGK.isHidden = false
//            }
           // imgGK.image = R.image.ic_question()
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgGK.isFemale = false
            imgGK?.data = dataa
        }
        
        if let player = playersFor(position: .cb)?.first {
            
            imgCB1.data = player
            setPlayerImage(imgView: imgCB1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgCB1.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgCB1)
            self.imgCB1?.shield = ^player.shield
            self.imgCB1?.isFemale = ^player.isFemale

        } else {
            
//            if !selectedAgeGroup.contains(0){
//                imgCB1.isHidden = true
//            }else{
//                imgCB1.isHidden = false
//            }
           // imgCB1.image = R.image.ic_question()
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgCB1?.isFemale = false
            imgCB1?.data = dataa
        }
        
        if let players = playersFor(position: .cb), players.count >= 2, let player = players.last {
            
            imgCB2.data = player
            setPlayerImage(imgView: imgCB2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0){
//                imgCB2.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgCB2)
            self.imgCB2?.shield = ^player.shield
            self.imgCB2?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgCB2.isHidden = true
//            }else{
//                imgCB2.isHidden = false
//            }
            
            //imgCB2.image = R.image.ic_question()
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgCB2?.isFemale = false
            imgCB2?.data = dataa
        }
        
        if let player = playersFor(position: .lb)?.first {
            
            imgLB.data = player
            setPlayerImage(imgView: imgLB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgLB.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgLB)
            self.imgLB?.shield = ^player.shield
            self.imgLB?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgLB.isHidden = true
//            }else{
//                imgLB.isHidden = false
//            }
          //  imgLB.image = R.image.ic_question()
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgLB?.isFemale = false
            imgLB?.data = dataa
            
        }
        
        if let player = playersFor(position: .rb)?.first {
            
            imgRB?.data = player
            setPlayerImage(imgView: imgRB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgRB.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgRB)
            self.imgRB?.shield = ^player.shield
            self.imgRB?.isFemale = ^player.isFemale

            
        } else {
//            if !selectedAgeGroup.contains(0) {
//                imgRB.isHidden = true
//            }else{
//                imgRB.isHidden = false
//            }
         //   imgRB.image = R.image.ic_question()
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgRB?.isFemale = false
            imgRB?.data = dataa
        }
        
        if let player = playersFor(position: .cdm)?.first {
            
            imgCDM?.data = player
            setPlayerImage(imgView: imgCDM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgCDM.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgCDM)
            self.imgCDM?.shield = ^player.shield
            self.imgCDM?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgCDM.isHidden = true
//            }else{
//                imgCDM.isHidden = false
//            }
           // imgCDM.image = R.image.ic_question()
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgCDM?.isFemale = false
            imgCDM?.data = dataa
        }
        
        if let player = playersFor(position: .lw)?.first {
            
            imgLW.data = player
            setPlayerImage(imgView: imgLW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0){
//                imgLW.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgLW)
            self.imgLW?.shield = ^player.shield
            self.imgLW?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0) {
//                imgLW.isHidden = true
//            }else{
//                imgLW.isHidden = false
//            }
           // imgLW.image = R.image.ic_question()
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgLW?.isFemale = false
            imgLW?.data = dataa
        }
        
        if let player = playersFor(position: .cam)?.first {
            
            imgRAM?.data = player
            setPlayerImage(imgView: imgRAM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgRAM.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgRAM)
            self.imgRAM?.shield = ^player.shield
            self.imgRAM?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0) {
//                imgRAM.isHidden = true
//            }else{
//                imgRAM.isHidden = false
//            }
            //imgRAM.image = R.image.ic_question()
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgRAM?.isFemale = false
            imgRAM?.data = dataa
        }
        
        if let player = playersFor(position: .rw)?.first {
            
            imgRW?.data = player
            setPlayerImage(imgView: imgRW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0) {
//                imgRW.isHidden = true
//            }
            checkGroup(player: player, imgView: imgRW)
            self.imgRW?.shield = ^player.shield
            self.imgRW?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgRW.isHidden = true
//            }else{
//                imgRW.isHidden = false
//            }
         //   imgRW.image = R.image.ic_question()
            
            
         //   imgRW?.imageData = nil
           // imgRW?.image
            //imgRW?.image =  #imageLiteral(resourceName: "ic_question")

//            if let img = urlStr, let imgUrl = URL(string : img) {
//                imgRW?.sd_imageIndicator = SDWebImageActivityIndicator.gray
//                imgRW?.loadImageWithUrl(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_question"), options: .highPriority, completed: nil)
//            }
            
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgRW?.isFemale = false
            imgRW?.data = dataa
            
        }
        
        if let player = playersFor(position: .st)?.first {
            
            imgST1?.data = player
            setPlayerImage(imgView: imgST1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
//            if !selectedAgeGroup.contains(0){
//                imgST1.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgST1)
            self.imgST1?.shield = ^player.shield
            self.imgST1?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0){
//                imgST1.isHidden = true
//            }else{
//                imgST1.isHidden = false
//            }
           // imgST1.image = R.image.ic_question()
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgST1?.isFemale = false
            imgST1?.data = dataa
        }
        
        if let players = playersFor(position: .st), players.count >= 2, let player = (players[1] as? JoinedPosition) {
            imgST2?.data = player
            setPlayerImage(imgView: imgST2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            
//            if !selectedAgeGroup.contains(0){
//                imgST2.isHidden = true
//            }
            
            checkGroup(player: player, imgView: imgST2)
            self.imgST2?.shield = ^player.shield
            self.imgST2?.isFemale = ^player.isFemale

        } else {
//            if !selectedAgeGroup.contains(0) {
//                
//                imgST2.isHidden = true
//            }else{
//                
//                imgST2.isHidden = false
//            }
           // imgST2.image = R.image.ic_question()
            let dataa = JoinedPeopleProfilePicURL()
            dataa.questionMarkShield = true
            imgST2?.isFemale = false
            imgST2?.data = dataa
        }
    }
    
    func playersFor(position: PositionsEn) -> [JoinedPosition]? {
        if typeTow == "TOTM"{
            return data?.totm?.team?.filter() { $0.position?.primary?.codeEn == position.rawValue }
        }
        return data?.totw?.team?.filter() { $0.position?.primary?.codeEn == position.rawValue }

    }
    
    func setPlayerImage(imgView: GrintafyPlayerCardImageView?, urlStr: String?,isFemale:Bool?) {
        imgView?.image = ^isFemale ? #imageLiteral(resourceName: "ic_girl_placeholder") : #imageLiteral(resourceName: "ic_place_holder")
        imgView?.imageData = nil
        if let img = urlStr, let imgUrl = URL(string : img) {
            imgView?.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imgView?.loadImageWithUrl(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
        }
    }
    
    func checkGroup(player:JoinedPosition,imgView:UIImageView){
        let playerAge = player.dob?.stringToFullDateFormat()
        let year = playerAge?.yearDifference
        let month = playerAge?.monthDifference
        guard let months = month,let years = year else {return}
        
        let fraction:Double = (Double(^months)/Double(^years))/12.0
        //print("Present Age",years,months)
        for ageGroup in selectedAgeGroup{
            if ageGroup == 13{
                if years <= ageGroup {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }
                }else{
                    imgView.isHidden = true
                }
            }else if ageGroup == 0{
                imgView.isHidden = false
            }else if ageGroup == 2024{
                if ^years <= ageGroup && ^years >= 20 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }else{
                        imgView.isHidden = true
                    }
                }else{
                    imgView.isHidden = true
                }
            }else if ageGroup == 24{
                if years >= 24{
                    imgView.isHidden = false
                    return
                }else{
                    imgView.isHidden = true
                }
            }else{
                if ^years <= ageGroup && ^years >= ageGroup - 1 {
                    if years == ageGroup && fraction <= 1{
                        imgView.isHidden = false
                        return
                    }else if years < ageGroup{
                        imgView.isHidden = false
                        return
                    }else{
                        imgView.isHidden = true
                    }
                }else{
                    imgView.isHidden = true
                }
            }
        }
        
    }
    
    func addTapGesturesOnImages() {
        imgGK.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .gk)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCB1.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCB2.addTapGesture(action: { [weak self] (gesture) in
            if let players = self?.playersFor(position: .cb), players.count >= 2, let player = players.last {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgLB.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .lb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRB.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .rb)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgCDM.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cdm)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgLW.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .lw)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRAM.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .cam)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgRW.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .rw)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgST1.addTapGesture(action: { [weak self] (gesture) in
            if let player = self?.playersFor(position: .st)?.first {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
        
        imgST2.addTapGesture(action: { [weak self] (gesture) in
            if let players = self?.playersFor(position: .st), players.count >= 2, let player = players.last {
                self?.openOtherUserProfile(userId: player._id)
            }
        })
    }
    
    // open Other User Profile
    func openOtherUserProfile(userId : String?){
        guard let id = userId else {return}
        
        /*
         let navigationController = UINavigationController.init()
         navigationController.isNavigationBarHidden = true
         
         let vc = StoryboardScene.SideMenu.profileViewController.instantiate()
         vc.otherUserId = id
         vc.modalPresentationStyle = .fullScreen
         navigationController.viewControllers = [vc]
         navigationController.modalPresentationStyle = .fullScreen
         ez.topMostVC?.presentVC(navigationController)

         */
        
        let navigationController = UINavigationController.init()
        navigationController.isNavigationBarHidden = true
        
        let vc = StoryboardScene.SideMenu.profileNewViewController.instantiate()//StoryboardScene.SideMenu.profileViewController.instantiate()
        vc.otherUserId = id
        vc.modalPresentationStyle = .overFullScreen
        navigationController.viewControllers = [vc]
        navigationController.modalPresentationStyle = .overFullScreen
        ez.topMostVC?.presentVC(navigationController)
    }
    
    

    
}
