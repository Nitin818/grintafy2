//
//  DiscoverGamesTVCell.swift
//  Grintafy
//
//  Created by admin on 03/02/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class DiscoverGamesTVCell: UITableViewCell {

    @IBOutlet weak var gameCV: UICollectionView!
    @IBOutlet weak var lblTitle: UILabel!
    @IBOutlet weak var imgViewArrow: UIImageView!
    
    var data:DiscoverTabData?{
        didSet{
          
        }
    }
    
    var clouserArrowClick:(()->())?
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL {
            imgViewArrow?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        gameCV.register(UINib(nibName: DiscoverGamesCVCell.className, bundle: nil), forCellWithReuseIdentifier: DiscoverGamesCVCell.className)
        gameCV.delegate = self
        gameCV.dataSource = self
        gameCV.reloadData()
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
    @IBAction func btnArrowClicked(_ sender: UIButton) {
        clouserArrowClick?()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension DiscoverGamesTVCell:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return data?.games?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: DiscoverGamesCVCell.className, for: indexPath) as? DiscoverGamesCVCell else {return UICollectionViewCell()}
        cell.comeFromFixture = "Play Game"
        if let games = data?.games?[indexPath.row]{
        if games.friends?.count == 0 || games.friends == nil {
            cell.stackViewJoinee.isHidden = true
            cell.viewJoineeFriendHeghtConstraint.constant = 0
            cell.stackJoineeBottomConstraint.constant = 10
            cell.belowViewHeight.constant = 70 + 30 //+ 30
            if games.captainVsCaptain == true || games.captainSet == true{
                //self.dataSource?.cellHeight = 346
            }else{
                // self.dataSource?.cellHeight = 229
            }
        }else if games.joinedCount == 0{
            cell.stackViewJoinee.isHidden = true
            cell.viewJoineeFriendHeghtConstraint.constant = 0
            cell.stackJoineeBottomConstraint.constant = 10
            cell.belowViewHeight.constant = 70 + 30 //+ 30
            if games.captainVsCaptain == true || games.captainSet == true{
                // self.dataSource?.cellHeight = 346
            }else{
                //  self.dataSource?.cellHeight = 229
            }
        }else{
            cell.stackViewJoinee.isHidden = false
            cell.viewJoineeFriendHeghtConstraint.constant = 24
            cell.stackJoineeBottomConstraint.constant = 16
            cell.belowViewHeight.constant = 104 + 40 //+ 30
            if games.captainVsCaptain == true || games.captainSet == true{
                // self.dataSource?.cellHeight = 380
            }else{
                //  self.dataSource?.cellHeight = 263
            }
        }
        cell.item = games
        cell.btnShare.tag = indexPath.row
        cell.clouserShare = {[self] tag in
            //      guard let gameData = games else {return}
            GIFLoader.shared.showGIFLoaderXib()
            let games = data?.games?[tag]
            let date = games?.dateWithTime?.miliSecondToDateStringWithLocale(format: "dd.MM.yy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            let time = games?.dateWithTime?.miliSecondToDateStringWithLocale(format: "hh:mm a" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
            
            let spanishMsg = "Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^games?.title)\nOn \(^date) \(^time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";
            
            let arabicMsg = "‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^games?.title) \n التاريخ و الوقت: \(^date) \(^games?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
            
            let englishMsg = "Ready for an exciting football match?🔥 \n Game name: \(^games?.title) \n Date & Time: \(^date) \(^games?.time) \n Click on the link for more details! \nGrintafy your game‼️"
            
            let msg = self.getShareMessage(title: ^games?.title, date: ^date, time: ^time,type:"")
            
            let text = L102Language.isSpanish ? spanishMsg : msg
            
            //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
            self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^games?._id, txt: ^text)
        }
    }
            
            return cell
        
        
        
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        
        if let games = data?.games?[indexPath.row]{
            if games.friends?.count == 0 || games.friends == nil {
                if games.captainVsCaptain == true || games.captainSet == true{
                    return CGSize(width: self.frame.size.width - 50, height:  326 + 40 + 40 )
                }else{
                    return CGSize(width: self.frame.size.width - 50, height:  229 + 40 + 40)
                }
            }else if games.joinedCount == 0{
                if games.captainVsCaptain == true || games.captainSet == true{
                    return CGSize(width: self.frame.size.width - 50, height:  326 + 40 + 40 )
                }else{
                    return CGSize(width: self.frame.size.width - 50, height:  229 + 40 + 40 )
                }
            }else{
                if games.captainVsCaptain == true || games.captainSet == true{
                    return CGSize(width: self.frame.size.width - 50, height:  360 + 40 + 40)
                }else{
                    return CGSize(width: self.frame.size.width - 50, height:  263 + 40 + 40)
                }
            }
        }
        
        return CGSize(width: self.frame.size.width - 50, height:  263 + 40 + 40)
       
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 0, bottom: 0, right: 40)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if Utility.shared.guestLogin(){
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if let games = data?.games?[indexPath.row]{
            
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()

          //  let vc = StoryboardScene.Play.gameDetailPlayerViewController.instantiate() //R.storyboard.play.gameDetailPlayerViewController()!
            vc.controllerTypee = "NewSearchResultsVC"
            vc.gameId = games._id
            ez.topMostVC?.pushVC(vc)
        }
    }
}
