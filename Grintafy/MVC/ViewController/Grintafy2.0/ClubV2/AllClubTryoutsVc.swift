//
//  AllClubTryoutsVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 20/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class AllClubTryoutsVc: UIViewController {

    // MARK: - Outlets
    @IBOutlet weak var collectionViewTryouts: UICollectionView!
    @IBOutlet weak var labelHeaderTitle: UILabel!
    @IBOutlet weak var viewTopHeader: UIView!
    @IBOutlet weak var buttonBack: UIButton!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var lblNodataTxt: UILabel!
    
    // MARK: - Properties
    let collectionViewHeaderFooterReuseIdentifier = "ClubCollectionHeader"
    let clubTryoutsIdentifier = "ClubTryoutCVC"
    var comeFrom: Comefrom?
    var arrayTryouts: [GameDetailData]?
    var tryOutType: String? = nil
    var userId: String? = nil
    var pageNo = 1
   
    // MARK: - ViewwLife Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        localizationSetup()
        registerCell()
        getAllTryouts()
        
    }
}

// MARK: - Custom Methods
extension AllClubTryoutsVc {
    
    func registerCell() {
        collectionViewTryouts.register(UINib(nibName: clubTryoutsIdentifier, bundle: nil), forCellWithReuseIdentifier: clubTryoutsIdentifier)
      
            collectionViewTryouts.es.addPullToRefresh { [weak self] in
                self?.pageNo = 1
                self?.getAllTryouts(isLoader: false)
            }
            
            collectionViewTryouts.es.addInfiniteScrolling { [weak self] in
                self?.pageNo += 1
                self?.getAllTryouts(isLoader: false)
            }
        
    }
    
    func localizationSetup() {
        viewTopHeader.isHidden = comeFrom == .clubProfile ? true : false
        
        if comeFrom == .upcomingTryout{
            labelHeaderTitle.text = "club.upcomingTryout".localized
        }else if comeFrom == .previousTryout{
            labelHeaderTitle.text = "club.expiredTryout".localized //"Previous Tryout".localized
        }else{
            labelHeaderTitle.text = "club.alltryouts".localized
        }
        if L102Language.isRTL{
            buttonBack.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        lblNodataTxt?.text = "No Results Found".localized
    }
}

// MARK: - Action
extension AllClubTryoutsVc {
    @IBAction func actionBack(_ sender: UIButton) {
        popVC()
    }
}

// MARK: - Collectionview Delegate and Datasources
extension AllClubTryoutsVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return arrayTryouts?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutsIdentifier, for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
        cell.allTry = true
        cell.object = arrayTryouts?[indexPath.row]
        
        let tryout = arrayTryouts?[indexPath.row]
        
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
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth, height: 240)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
//        let vc = StoryboardScene.ClubV2.TryoutDetailVc.instantiate()
//        vc.tryoutObject = arrayTryouts?[indexPath.row]
//        ez.topMostVC?.pushVC(vc)
        
      //  guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
        let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
        vc.comeFrom = .clubHome
        vc.gameId = arrayTryouts?[indexPath.row]._id
        vc.titleText = "Tryout Detail".localized
        ez.topMostVC?.pushVC(vc)
    }
}

// MARK: - Service Implementation
extension AllClubTryoutsVc {
    func getAllTryouts(isLoader:Bool=true) {
        
        var lat = LocationManager.shared.latitude
        var lng = LocationManager.shared.longitude
        
        if lat == 0.0 || lng == 0.0 {
            //default saudi arabia lat long
            lat = 23.109525
            lng = 46.448223
        }
        
        
        APIManager.shared.request(with: HomeEndPoint.getPlay(pageNo: pageNo, type: "tryout", lat: lat, long: lng, tryoutType: tryOutType, userId: userId,screen: nil), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
           
            switch response {
            case .success(let responseValue):
                if let data =  responseValue as? SearchGameData {
                    if weakSelf.pageNo == 1 {
                        weakSelf.arrayTryouts = data.list
                        if data.list?.count == 0{
                            weakSelf.viewNoData.isHidden = false
                        }else{
                            weakSelf.viewNoData.isHidden = true
                        }
                    } else {
                        data.list?.forEach({ detail in
                            weakSelf.arrayTryouts?.append(detail)
                        })
                    }
                    weakSelf.collectionViewTryouts.reloadData()
                }
                break
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
            weakSelf.collectionViewTryouts.es.stopPullToRefresh()
            weakSelf.collectionViewTryouts.es.stopLoadingMore()
            
        }, loader: isLoader)
        
    }
}
