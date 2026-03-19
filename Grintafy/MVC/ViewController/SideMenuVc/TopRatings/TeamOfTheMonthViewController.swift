//
//  TeamOfTheMonthViewController.swift
//  Grintafy
//
//  Created by MACMINI_CBL on 1/25/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel
import SDWebImage

class TeamOfTheMonthViewController: BaseViewController {

    @IBOutlet var imgViewbg: UIImageView!
    @IBOutlet var lblTitle: UILabel!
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
    @IBOutlet var tableViewPlayers: UITableView!
    @IBOutlet var lblPlayers: UILabel?
    @IBOutlet weak var btnListGrid: UIButton!
    
    var modelFeeds : Feeds?
    var isForMonth: Bool = false
    var postId: String?
    
    var isListViewEnabled: Bool = false {
        didSet {
            UIView.animate(withDuration: 0.5, delay: 0,
                           options: UIView.AnimationOptions.curveEaseInOut,
                           animations: { [weak self] in
                self?.tableViewPlayers.reloadData()
            }, completion: nil)
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        imgGK.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCB1.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCB2.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgLB.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRB.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgCDM.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgLW.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRAM.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgRW.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgST1.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imgST2.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)


        imgViewbg.image = isForMonth ? R.image.rectangle_expand_green() : R.image.rectangle_epand_grey()
        lblTitle.text = isForMonth ? "Team of the month".localized : "Team of the week".localized
        
        let nib = UINib(nibName: CellIdentifiers.grintaCardHeaderView.rawValue, bundle: nil)
        tableViewPlayers.register(nib, forHeaderFooterViewReuseIdentifier: CellIdentifiers.grintaCardHeaderView.rawValue)
        tableViewPlayers.backgroundColor = #colorLiteral(red: 0, green: 0, blue: 0, alpha: 0)
        
        addTapGesturesOnImages()
        isListViewEnabled = false
        
        if modelFeeds == nil {
            apiPostDetail()
            
        } else {
            setUpPlayers()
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
    
    func setUpPlayers() {
        if let player = playersFor(position: .gk)?.first {
            imgGK.data = player
            setPlayerImage(imgView: imgGK, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgGK?.shield = ^player.shield
            imgGK?.isFemale = ^player.isFemale
            
        } else {
            imgGK.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cb)?.first {
            imgCB1.data = player

            setPlayerImage(imgView: imgCB1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgCB1?.shield = ^player.shield
            imgCB1?.isFemale = ^player.isFemale
        } else {
            imgCB1.image = R.image.ic_question()
        }
        
        if let players = playersFor(position: .cb), players.count >= 2, let player = players.last {
            imgCB2.data = player

            setPlayerImage(imgView: imgCB2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgCB2?.shield = ^player.shield
            imgCB2?.isFemale = ^player.isFemale
        } else {
            imgCB2.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .lb)?.first {
            imgLB.data = player

            setPlayerImage(imgView: imgLB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgLB?.shield = ^player.shield
            imgLB?.isFemale = ^player.isFemale
        } else {
            imgLB.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .rb)?.first {
            imgRB.data = player

            setPlayerImage(imgView: imgRB, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgRB?.shield = ^player.shield
            imgRB?.isFemale = ^player.isFemale
        } else {
            imgRB.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cdm)?.first {
            imgCDM.data = player

            setPlayerImage(imgView: imgCDM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgCDM?.shield = ^player.shield
            imgCDM?.isFemale = ^player.isFemale
        } else {
            imgCDM.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .lw)?.first {
            imgLW.data = player

            setPlayerImage(imgView: imgLW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgLW?.shield = ^player.shield
            imgLW?.isFemale = ^player.isFemale
        } else {
            imgLW.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .cam)?.first {
            imgRAM.data = player

            setPlayerImage(imgView: imgRAM, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgRAM?.shield = ^player.shield
            imgRAM?.isFemale = ^player.isFemale
        } else {
            imgRAM.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .rw)?.first {
            imgRW.data = player

            setPlayerImage(imgView: imgRW, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgRW?.shield = ^player.shield
            imgRW?.isFemale = ^player.isFemale
        } else {
            imgRW.image = R.image.ic_question()
        }
        
        if let player = playersFor(position: .st)?.first {
            imgST1.data = player

            setPlayerImage(imgView: imgST1, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgST1?.shield = ^player.shield
            imgST1?.isFemale = ^player.isFemale
        } else {
            imgST1.image = R.image.ic_question()
        }
        
        if let players = playersFor(position: .st), players.count >= 2, let player = players.last {
            imgST2.data = player

            setPlayerImage(imgView: imgST2, urlStr: player.mainImage?.thumbnail, isFemale: ^player.isFemale)
            imgST2?.shield = ^player.shield
            imgST2?.isFemale = ^player.isFemale
        } else {
            imgST2.image = R.image.ic_question()
        }
        lblPlayers?.text = "Player Details".localized//["Player Details".localized, "\(/modelFeeds?.team?.count)"].joined(separator: " • ")
    }
    
    func playersFor(position: PositionsEn) -> [JoinedPosition]? {
        return modelFeeds?.team?.filter() { $0.position?.primary?.codeEn == position.rawValue }
    }
    
    func setPlayerImage(imgView: GrintafyPlayerCardImageView?, urlStr: String?,isFemale:Bool?) {
        imgView?.image = ^isFemale ? #imageLiteral(resourceName: "ic_girl_placeholder") : #imageLiteral(resourceName: "ic_place_holder")
        imgView?.imageData = nil
        if let img = urlStr, let imgUrl = URL(string : img) {
            imgView?.sd_imageIndicator = SDWebImageActivityIndicator.gray
            imgView?.loadImageWithUrl(with: imgUrl, placeholderImage: #imageLiteral(resourceName: "ic_place_holder"), options: .highPriority, completed: nil)
        }
    }
    
    // open Other User Profile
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
    }
    
    //MARK:=>  Actions
    @IBAction func btnListGridEnableDisableAction(_ sender: UIButton) {
        sender.isSelected = !sender.isSelected
        isListViewEnabled = sender.isSelected
    }
    //MARK: APIs
    func apiPostDetail() {
        
        APIManager.shared.request(with: NotificationEndPoint.getPostById(postId: postId) , completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let responses = responseValue  as? PostDetailModel else {return}
                guard let data = responses.data else {return}
                
                self?.modelFeeds = data
                self?.setUpPlayers()
                self?.tableViewPlayers.reloadData()
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
}

extension TeamOfTheMonthViewController: UITableViewDelegate, UITableViewDataSource {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CellIdentifiers.joinedPlayerTableViewCell.rawValue) as? JoinedPlayerTableViewCell
        let player = modelFeeds?.team?[indexPath.row]
        cell?.item = player
        cell?.selectionStyle = .none
        
        cell?.btnChat?.setImage(AppMode.isDarkMode ? #imageLiteral(resourceName: "ic_chat_new_dark"):#imageLiteral(resourceName: "ic_chat_group.png") , for: .normal)
        cell?.imgPlayer.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        cell?.btnChat?.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        cell?.btnChat?.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), forState: .normal)
        cell?.lblKeyPosition?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1) : #colorLiteral(red:0.1019607843, green:0.1019607843, blue:0.1019607843, alpha:1)
        cell?.lblPlayerName?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        cell?.lblRating?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        cell?.lblKeyPosition?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        cell?.lblPhoneNumber?.textColor = AppMode.isDarkMode ? #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)

        return cell!
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return isListViewEnabled ? ^modelFeeds?.team?.count : 0
    }
    
    func tableView(_ tableView: UITableView, viewForHeaderInSection section: Int) -> UIView? {
        guard let headerView = tableView.dequeueReusableHeaderFooterView(withIdentifier: "GrintaCardHeaderView") as? GrintaCardHeaderView else {
            fatalError()
        }
        headerView.joindedPlayers = modelFeeds?.team ?? []
        return headerView
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        let player = modelFeeds?.team?[indexPath.row]
        player?.openOtherUserProfile()
    }
    
    func tableView(_ tableView: UITableView, heightForHeaderInSection section: Int) -> CGFloat {
        //Don't show header size if count == 0 or list view enabled.
        let ifWeCanShowHeader = (isListViewEnabled || modelFeeds?.team?.count == 0)
        return ifWeCanShowHeader ? 0 : 560
    }
    
    func scrollViewDidScroll(_ scrollView: UIScrollView) {
        appDel?.easyTip?.dismiss()
    }
}
