//
//  ClubTryoutNewCVC.swift
//  Grintafy
//
//  Created by admin on 14/10/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubTryoutNewCVC: UICollectionViewCell {

    @IBOutlet weak var clubTryoutNewCV: UICollectionView!
    
    //var object: ClubModel?
    var tryOutsArr : [GameDetailData]?
    
    let clubTryoutIdentifier = "ClubTryoutCVC"
    let clubCellIdentifier = "ClubNewCVC"
    
    override func awakeFromNib() {
        super.awakeFromNib()
        // Initialization code
   
    }
    
    func registerCell(){
        clubTryoutNewCV.register(UINib(nibName: AdsTryoutNewCVCell.className, bundle: nil), forCellWithReuseIdentifier: AdsTryoutNewCVCell.className)
        clubTryoutNewCV.register(UINib(nibName: clubTryoutIdentifier, bundle: nil), forCellWithReuseIdentifier: clubTryoutIdentifier)
        if L102Language.isRTL{
            clubTryoutNewCV.semanticContentAttribute = .forceRightToLeft
        }
        clubTryoutNewCV.delegate = self
        clubTryoutNewCV.dataSource = self
        clubTryoutNewCV.reloadData()
        
        if tryOutsArr?.count ?? 0 > 0{
            if L102Language.isRTL{
                let indexPath = IndexPath(item: 0, section: 0)
                clubTryoutNewCV.scrollToItem(at: indexPath, at: .left, animated: false)
            }
        }
        
    }

}

// MARK: - Collectionview Delegate and Datasources
extension ClubTryoutNewCVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    func numberOfSections(in collectionView: UICollectionView) -> Int {
        return 1
    }
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
       
        return tryOutsArr?.count ?? 0
        
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
     
        if tryOutsArr?[indexPath.row].advertisement != nil{
               
               guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: AdsTryoutNewCVCell.className, for: indexPath) as? AdsTryoutNewCVCell else {return UICollectionViewCell()}
               
               cell.modelAds = tryOutsArr?[indexPath.row].advertisement
             //  cell.delegate = self
               cell.index = indexPath
               return cell
               
           }else{
               
               guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutIdentifier, for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
               cell.viewNoData?.isHidden = true
               cell.mainView?.isHidden = false
               cell.viewBg?.isHidden = false
               
               cell.object = tryOutsArr?[indexPath.row]
               let tryout = tryOutsArr?[indexPath.row]
               cell.clouserTryoutShare = {
             //      guard let gameData = games else {return}
                   GIFLoader.shared.showGIFLoaderXib()
                   let date = tryout?.date?.miliSecondToDateStringWithLocale(format: "EEEE, dd MMMM yyyy" , locale : L102Language.isRTL ? Keys.localeAr.rawValue: Keys.localeEN.rawValue)
                   
                   let spanishMsg = "¡No te pierdas esta oportunidad! participa ahora ⚽️😎"  //"Quieres jugar a un increíble juego?🔥🔥?\n•\n\(^tryout?.title)\nOn \(^date) \(^tryout?.time)\nHaz clic en el enlace y mira quien está jugando\nLocalización \nCompartir \nDespués del juego puedes. ...calificar a los jugadores con los que jugaste. ⭐ Vota por el hombre del partido. 🥇 Sube el marcador y las estadísticas del juego. ⚽ Sube los videos de tus goles o las fotos. 🎥📸-\n-\n-Muéstranos tu Grinta. 🔥";

                   let arabicMsg = "لاتفوت فرصة الانضمام للتجربة ⚽️😎" //"‎جاهز لمباراة رهيبة؟🔥? \n اسم التمرين: \(^tryout?.title) \n التاريخ و الوقت: \(^date) \(^tryout?.time) \n اضغط على الرابط للتفاصيل!‎قرنتافاي لعبك ‼️"
                   
                   let englishMsg = "Dont miss this chanace ! participate now ⚽️😎"//"Ready for an exciting football match?🔥 \n Tryout name: \(^tryout?.title) \n Date & Time: \(^date) \(^tryout?.time) \n Click on the link for more details! \nGrintafy your game‼️"
                   
                   let msg = self.getShareMessage(title: ^tryout?.title, date: ^date, time: ^tryout?.time,type:"tryout")
                   
                   let text = L102Language.isSpanish ? spanishMsg : msg
                   
           //        let text = L102Language.isRTL ? "سلام، شوف رابط التمرين هذا في قرنتافاي، تلعب؟حابب تلعب تمرين ناااار🔥🔥؟\n•\n\(/gameData.title)\n\(/date) \(/gameData.time)\nافتح التطبيق و شوف تفاصيل التمرين...\nمين لاعب👥\nالمكان 🗺\nالمبلغ 💵\nبعد التمرين تقدر ،\nتقيم اللي لعبت معهم ⭐\nتختار افضل لاعب في التمرين 🥇\nتوثق احصائيات التمرين ⚽\n فيديو لاهدافك او صورك 🎥📸\n•\n•\nورينا اذا عندك قرنتا 🔥" : L102Language.isSpanish ? spanishMsg : "Wanna play an amazing game🔥🔥🔥?\n•\n\(/gameData.title)\nOn \(/date) \(/gameData.time)\nClick on the link and see\nWho’s playing 👥\nLocation 🗺\nShare 💵\nAfter the game you can ...\nRate players you played with ⭐\nVote for man of the match 🥇\nUpload game score card and stats ⚽\nUpload videos of your goals or pictures 🎥📸\n•\n•\nShow us your Grinta 🔥"
                   self.CreateBranchIOLink(type: DeeplinkType.gameShared.rawValue , id : ^tryout?._id, txt: ^text)
               }
               
               
               return cell
           }
        
    }
    
    
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        var cellWidth = 0.0
        if tryOutsArr?.count == 1{
             cellWidth = self.frame.size.width - 35
        }else{
            cellWidth = self.frame.size.width - 40
        }
//        return CGSize(width: cellWidth , height: 120)
        
        if tryOutsArr?.count == 0{
            return CGSize(width: cellWidth, height: 200)
        }
        if tryOutsArr?[indexPath.row].advertisement != nil{
            
            if tryOutsArr?[indexPath.row].advertisement?.url == "" || tryOutsArr?[indexPath.row].advertisement?.url == nil {
                let heightAdvertisement = ((tryOutsArr?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width))
                return CGSize(width: cellWidth, height: heightAdvertisement /*103*/)
             }else{
                 let heightAdvertisement = ((tryOutsArr?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width))
                 return CGSize(width: cellWidth, height: heightAdvertisement + 153)
             }
           
//                let heightAdvertisement = ((clubHomeModel?.tryOuts?[indexPath.row].advertisement?.media?.first?.ratio ?? 0.32) * (UIScreen.main.bounds.width)) //+ 133 + 20
//                return CGSize(width: cellWidth, height: heightAdvertisement + 153)
        }
        return CGSize(width: cellWidth, height: 240)
       
    }
    

    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
            
        return UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 40)
        
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if tryOutsArr?[indexPath.row].advertisement == nil{
          //  guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.comeFrom = .clubHome
            vc.titleText = "Tryout Detail".localized
            vc.gameId = tryOutsArr?[indexPath.row]._id
            ez.topMostVC?.pushVC(vc)
        }
    }
 
}


