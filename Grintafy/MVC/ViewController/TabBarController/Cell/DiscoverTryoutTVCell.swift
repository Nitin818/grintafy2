//
//  DiscoverTryoutTVCell.swift
//  Grintafy
//
//  Created by admin on 03/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverTryoutTVCell: UITableViewCell {
    
    @IBOutlet weak var btnUpload: UIButton!
    @IBOutlet weak var tryoutCV: UICollectionView!
    @IBOutlet weak var imgViewArrow: UIImageView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var viewPlaceholder: UIView!
    @IBOutlet weak var lblNoTryoutTxt: UILabel!
    @IBOutlet weak var imgViewNoData: UIImageView!
    
    var clouserArrowClick : (()->())?
    var clouserUploadClick : (()->())?
    var comeFromClubTryout = false
    var data:DiscoverTabData?{
        didSet{
            if data?.tryouts?.count ?? 0 > 0{
                viewPlaceholder?.isHidden = true
                tryoutCV?.isHidden = false
            }else{
                viewPlaceholder?.isHidden = false
                tryoutCV?.isHidden = true
            }
        }
    }
    
    var tryouts:[GameDetailData]?{
        didSet{
            if tryouts?.count ?? 0 > 0{
                viewPlaceholder?.isHidden = true
                tryoutCV?.isHidden = false
                if L102Language.isRTL{
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) { [self] in
                        let indexPath = IndexPath(item: 0, section: 0)
                        tryoutCV.scrollToItem(at: indexPath, at: .left, animated: false)
                    }
             
                }
            }else{
                imgViewNoData?.image = UIImage(named: "ic_placeholder_tryouts_new")
                lblNoTryoutTxt.text = "No tryouts right now , use this time to level up your skill and play more games".localized
                viewPlaceholder?.isHidden = false
                tryoutCV?.isHidden = true
            }
            tryoutCV?.reloadData()
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        btnUpload?.titleLabel?.font = UIFont(name: "CircularStd-Book", size: 14)
        btnUpload?.setTitle("Join".localized, for: .normal)
        lblNoTryoutTxt?.font = UIFont(name: "CircularStd-Bold", size: 16)
        if L102Language.isRTL {
            imgViewArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        tryoutCV.register(UINib(nibName: ClubTryoutCVC.className, bundle: nil), forCellWithReuseIdentifier: ClubTryoutCVC.className)
        tryoutCV.delegate = self
        tryoutCV.dataSource = self
        tryoutCV.reloadData()

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func arrowClicked(_ sender: UIButton) {
        clouserArrowClick?()
    }
    
    @IBAction func uploadClick(_ sender: UIButton) {
        clouserUploadClick?()
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension DiscoverTryoutTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        if comeFromClubTryout == true{
            return tryouts?.count ?? 0
        }
        return data?.tryouts?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "ClubTryoutCVC", for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
    
        cell.viewNoData?.isHidden = true
        cell.mainView?.isHidden = false
        cell.viewBg?.isHidden = false
        var tryouts1:GameDetailData?
        if comeFromClubTryout == true{
            tryouts1 =  tryouts?[indexPath.row]
            cell.object = tryouts?[indexPath.row]
        }else{
            tryouts1 = data?.tryouts?[indexPath.row]
            cell.object = data?.tryouts?[indexPath.row]
        }
        
        cell.clouserTryoutShare = {
      //      guard let gameData = games else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let date = tryouts1?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            
            let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

            let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
            
            let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
            
            let msg = self.getShareMessage(title: ^tryouts1?.title, date: ^date, time: ^tryouts1?.time,type:"tryout")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
    //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryouts1?._id, txt: ^text)
        }
        
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        return CGSize(width: self.frame.size.width - 40, height: 227)
    }

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
     
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        
        if comeFromClubTryout == true{
            if tryouts?[indexPath.row].advertisement == nil{
                // guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.comeFrom = .clubHome
                vc.titleText = "Tryout Detail".localized
                vc.gameId = tryouts?[indexPath.row]._id
                ez.topMostVC?.pushVC(vc)
            }
        }else{
            
            if data?.tryouts?[indexPath.row].advertisement == nil{
                // guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
                let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
                vc.comeFrom = .clubHome
                vc.titleText = "Tryout Detail".localized
                vc.gameId = data?.tryouts?[indexPath.row]._id
                ez.topMostVC?.pushVC(vc)
            }
        }
    }
}
