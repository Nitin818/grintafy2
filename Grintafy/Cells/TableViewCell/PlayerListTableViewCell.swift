//
//  PlayerListTableViewCell.swift
//  Grintafy
//
//  Created by OSX on 29/01/18.
//  Copyright © 2018 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa


protocol PlayerListTableViewCellDelegate: class {
    
    func inviteAndFollowPlayer(type : Int? , model : PlayerData? , indexPath: IndexPath?)
    func openOtherUserProfile(model: PlayerData? , indexPath : IndexPath?)
}

extension PlayerListTableViewCellDelegate {
    func inviteAndFollowPlayer(type: Int?, model: PlayerData?, indexPath: IndexPath?) {
        
    }
}

class PlayerListTableViewCell: UITableViewCell {
    
    @IBOutlet weak var grintafyPlusIconName: UIImageView!
    @IBOutlet weak var wConstraintPromoted: NSLayoutConstraint!
    @IBOutlet weak var imageViewPromoted: UIImageView!
    
    @IBOutlet var vwCellBg: UIView?

    @IBOutlet var lblStatsDisplay: [UILabel]!

    @IBOutlet weak var btnShare: UIButton?
    
    @IBOutlet weak var imageViewPlayerPic: GrintafyPlayerCardImageView!
    @IBOutlet weak var lblPlayerName: UILabel!
    @IBOutlet weak var ratingViewPlayer: HCSStarRatingView!
    
    @IBOutlet weak var lblRatingCount: UILabel!
    @IBOutlet weak var lblGameCount: UILabel!
    
    @IBOutlet weak var lblPlayerGoals: UILabel!
    @IBOutlet weak var lblPlayerAssists: UILabel!
    @IBOutlet weak var lblNutmegs: UILabel!
    
    @IBOutlet weak var btnInvite: UIButton!
    @IBOutlet weak var btnFollow: UIButton!
    @IBOutlet weak var lblPlayerPosition: UILabel!
    
    @IBOutlet weak var lcConstraintsRatio: NSLayoutConstraint!
    
    @IBOutlet weak var lcConstraintsLeadingOfStackView: NSLayoutConstraint!
    @IBOutlet weak var lcConstraintHorizontalOfSeperatorView: NSLayoutConstraint!
    @IBOutlet weak var lblCityAndAge: UILabel!
    //MARK: - Property
    var selectedIndexPath : IndexPath?
    var modelData : PlayerData?
    let disposeBag = DisposeBag()

    weak var delegate : PlayerListTableViewCellDelegate?
    var myCreatedGameCount : Int?
    
    
    func setUpTheme() {

        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)
         
        
        vwCellBg?.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        lblPlayerPosition.backgroundColor = AppMode.isDarkMode ? #colorLiteral(red: 0.1490196078, green: 0.1490196078, blue: 0.1490196078, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)//AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 1, green: 1, blue: 1, alpha: 1)
        lblPlayerPosition.borderColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        imageViewPlayerPic.borderLayerColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        lblPlayerPosition.textColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        themeService.rx
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerName.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblRatingCount.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblCityAndAge.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblGameCount.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerAssists.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblPlayerGoals.rx.textColor))
            .bind({ $0.editProfileButtonTitleColor }, to: (lblNutmegs.rx.textColor))

//            .bind({ $0.backgroundColor }, to: (lblPlayerPosition.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnAll.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnNearBy.rx.backgroundColor))
//            .bind({ $0.editProfileButtonBackgroundColor }, to: (btnOthers.rx.backgroundColor))
            .disposed(by: self.disposeBag)

        }

    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
        setUpTheme()

        
        if L102Language.isRTL {
            ratingViewPlayer.transform = CGAffineTransform(scaleX: -1, y: 1)
            lblPlayerGoals.textAlignment = .right
            lblPlayerAssists.textAlignment = .right
            lblNutmegs.textAlignment = .right
            lblGameCount.textAlignment = .right
            
            for lbl in lblStatsDisplay {
                lbl.textAlignment = .right
            }
            
            lcConstraintHorizontalOfSeperatorView.constant = 6
            
        } else {
        
             lcConstraintHorizontalOfSeperatorView.constant = -6
        }
        
        if Screen.HEIGHT  == 667.0 {
            lcConstraintsLeadingOfStackView.constant = 32
        } else if Screen.HEIGHT >= 736.0 {
            lcConstraintsLeadingOfStackView.constant = 36
        }
        
        btnInvite.setTitleColor(AppMode.isDarkMode ? UIColor.white : UIColor.black, for: .normal)
        print(Screen.WIDTH)
        
   //     lcConstraintsRatio.constant =  -8
        imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)
        // Configure the view for the selected state
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        
        imageViewPlayerPic.playerData = self.modelData
        imageViewPlayerPic?.imageData = nil
        imageViewPlayerPic?.image = nil
        imageViewPlayerPic.border.strokeColor = UIColor.clear.cgColor
        
        
        //imageViewPlayerPic.image = #imageLiteral(resourceName: "ic_placeholder_B")
    }
    
    
    //MARK: - CONFIGURE DISCOVER PLAYER CELL
    func configureCell (model : PlayerData , indexPath : IndexPath , myCreatedGameCount: Int?) {
        
        if (model.grintafyPlus){
            vwCellBg?.borderWidth = 1
            grintafyPlusIconName.isHidden = false
            btnFollow.setImage(UIImage(named: "GrintafyPlusIconSmall"), for: .normal)
        }else{
            grintafyPlusIconName.isHidden = true
            btnFollow.setImage(nil, for: .normal)
            vwCellBg?.borderWidth = 0
        }
        
        imageViewPlayerPic.playerData = model
        imageViewPromoted?.isHidden = !(^model.isPromoted)
        imageViewPromoted?.image = L102Language.isRTL ? #imageLiteral(resourceName: "ic_promoted-arabic") : UIImage(named: "ic_promoted".localized)
        wConstraintPromoted?.constant = ^model.isPromoted ? 55 : 0
        
        selectedIndexPath = indexPath
        modelData = model
        
        self.myCreatedGameCount = myCreatedGameCount
        setupProfilePic()
        

        lblPlayerName.text = model.fullName
        ratingViewPlayer.value = CGFloat((^model.avgRating as NSString).floatValue)
        
        lblPlayerPosition.text = L102Language.isRTL ? model.position?.primary?.codeAr : model.position?.primary?.codeEn
        lblPlayerPosition.isHidden = model.position?.primary == nil
        
        //Change
        let dob = model.dob?.stringToFullDateFormat()
        let myDOB = Calendar.current.date(from: DateComponents(year: dob?.year, month: dob?.month, day: dob?.day))!
        
        let myAge = myDOB.age
        let years = (L102Language.isRTL ? "عام" : "years")
        let arData =  L102Language.isRTL ? ^model.city?.ar  + " · " : ^model.city?.en  + " · "
        let enData = arData + ^myAge.toString + " " + years
        
        //lblCityAndAge.text = (L102Language.isRTL ? /model.city?.ar : enData)
        
        if ^model.city?.ar == "" {
            lblCityAndAge.text = ^myAge.toString + " " + (L102Language.isRTL ? "عام" : "years".localized)
        }
        else{
             lblCityAndAge.text = enData
                ///myAge.toString + " " + (L102Language.isRTL ? "عام" : "years")
        }
        let avgRating = model.avgRating?.toFloat()
        lblRatingCount.text = "\(String(format: "%.0f", (^(avgRating) * 20))) " + "(" + ^model.rating?.toString + ")"

        lblNutmegs.text = ^model.stats?.nutmegs?.toString
        lblGameCount.text = ^model.stats?.totalgame?.toString
        lblPlayerAssists.text = ^model.stats?.assists?.toString
        lblPlayerGoals.text = ^model.stats?.goals?.toString
        
        if model.isFollowing == true {
            setupButton(txtColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), backgroundColor: .clear , title: "string.followingDiscoverPlayer".localized)
            
        } else {
            setupButton(txtColor: AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) :  #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), backgroundColor:  .clear , title: "string.follow".localized)
        }
        
        btnInvite.layer.opacity = myCreatedGameCount == 0 ? 0.66 : 1.0
        
        if myCreatedGameCount == 0 {
          
//            btnInvite?.setBackgroundColor(#colorLiteral(red: 0.8588235294, green: 0.9058823529, blue: 0.8196078431, alpha: 1), forState: .normal)
//            btnInvite?.setTitleColor(#colorLiteral(red: 0.631372549, green: 0.7058823529, blue: 0.5647058824, alpha: 1), for: .normal)
//            btnInvite?.layer.borderColor = UIColor.clear.cgColor

        } else {
//            btnInvite?.setBackgroundColor(#colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1), forState: .normal)
//            btnInvite?.setTitleColor(#colorLiteral(red: 1, green: 1, blue: 1, alpha: 1), for: .normal)
//            btnInvite?.layer.borderColor = #colorLiteral(red: 0.3, green: 0.41, blue: 0.21, alpha: 1)


        }
    }
    
    func setupProfilePic() {
        imageViewPlayerPic.data = modelData
        imageViewPlayerPic.image = ^modelData?.isFemale ? UIImage(named: "ic_girl_placeholder") : UIImage(named: "ic_place_holder")
        imageViewPlayerPic.loadImageWithUrl(with: URL.init(string: ^modelData?.profilePicURL?.thumbnail)  , placeholderImage: R.image.ic_place_holder()  , options: []) { [weak self] (image, error, type, url) in
            
            if url != nil && (^self?.modelData?.profilePicURL?.thumbnail != ^url?.absoluteString) {
                self?.setupProfilePic()
            }
        }
//        self.lblPlayerPosition.backgroundColor = UIColor.color_bg_new
        if (^modelData?.grintafyPlus){
            
            self.lblPlayerPosition.borderColor = UIColor.colorGrintafyPlusYellow
            self.lblPlayerPosition.textColor = UIColor.colorGrintafyPlusYellow

        }else{
            
            self.lblPlayerPosition.borderColor = (JourneyType(rawValue: ^modelData?.shield) == .Amateur) ? (^modelData?.isFemale ? UIColor(hexString: "#D04373") : AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)) : JourneyType(rawValue: ^modelData?.shield)?.getBallColor()
            self.lblPlayerPosition.textColor = self.lblPlayerPosition.borderColor

        }
        

        self.imageViewPlayerPic?.shield = ^modelData?.shield
        self.imageViewPlayerPic?.isFemale = ^modelData?.isFemale
    }
    
    func setupButton(txtColor : UIColor , backgroundColor : UIColor , title : String) {
        
        btnFollow?.setBackgroundColor(backgroundColor, forState: .normal)
        
        if (^modelData?.grintafyPlus){
            btnFollow.setTitleColor(UIColor.colorGrintafyPlusYellow, for: .normal)
        }else{
            btnFollow?.setTitleColor(txtColor, for: .normal)

        }
        
        btnFollow?.setTitle(title, for: .normal)
    }
    
    //MARK: - Btn's Action
    @IBAction func actionInvite(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        if myCreatedGameCount != 0 {
            self.delegate?.inviteAndFollowPlayer(type: 1, model: modelData, indexPath: selectedIndexPath)
        }
    }

    @IBAction func btnACtnShareProfile(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
         self.delegate?.inviteAndFollowPlayer(type: 2, model: modelData, indexPath: selectedIndexPath)

        
    }
    
    
    @IBAction func actionFollow(_ sender: UIButton) {
        
        sender.ownExclusiveTouch()
        
        self.delegate?.inviteAndFollowPlayer(type: 0, model: modelData, indexPath: selectedIndexPath)
    }
}
