//
//  ClubProfileSectionTVC.swift
//  Grintafy
//
//  Created by CBL-MacMini on 06/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class ClubProfileSectionTVC: UITableViewCell {
    
    // MARK: - Outlets
    @IBOutlet weak var collectionViewTryouts: UICollectionView!
    @IBOutlet weak var viewSection: UIView!
    @IBOutlet weak var labelSectionTitle: UILabel!
    @IBOutlet weak var viewNoData: UIView!
    @IBOutlet weak var labelNoResult: UILabel!
    @IBOutlet weak var btnArroww: UIButton!
    @IBOutlet weak var collectionHeightConstraint: NSLayoutConstraint!
    
    // MARK: - Properties
    var clubId: String?
    var sectionIndex = -1
    let clubTryoutsIdentifier = "ClubTryoutCVC"
    let clubCampIdentifier = "ClubCampCVC"
    let clubChallengeIdentifier = "ClubChallengesCVC"
    let clubExpireChallengeIdentifier = "ExpiredChallengeCVCell"
    
    var comeFrom: Comefrom?
    var arrayTryouts: [GameDetailData]? {
        didSet {
            collectionViewTryouts.reloadData()
            collectionViewTryouts.isHidden = arrayTryouts?.count ?? 0 > 0 ? false : true
            if L102Language.isRTL {
                if arrayTryouts?.count ?? 0 > 0 {
                    self.collectionViewTryouts.scrollToItem(at: IndexPath(item: 0, section: 0) as IndexPath, at: .right, animated: false)
                }
                collectionViewTryouts.semanticContentAttribute = .forceRightToLeft
            }
            viewNoData.isHidden = !collectionViewTryouts.isHidden
        }
    }
    
    var arrayCamp: [CampData]? {
        didSet {
            collectionViewTryouts.reloadData()
            collectionViewTryouts.isHidden = arrayCamp?.count ?? 0 > 0 ? false : true
            if L102Language.isRTL {
                if arrayCamp?.count ?? 0 > 0 {
                    self.collectionViewTryouts.scrollToItem(at: IndexPath(item: 0, section: 0) as IndexPath, at: .right, animated: false)
                }
                collectionViewTryouts.semanticContentAttribute = .forceRightToLeft
            }
            viewNoData.isHidden = !collectionViewTryouts.isHidden
        }
    }
    
    var arrayChallenge: [ChallengeModel]? {
        didSet {
            collectionViewTryouts.reloadData()
            if L102Language.isRTL {
                if arrayChallenge?.count ?? 0 > 0 {
                    self.collectionViewTryouts.scrollToItem(at: IndexPath(item: 0, section: 0) as IndexPath, at: .right, animated: false)
                }
                collectionViewTryouts.semanticContentAttribute = .forceRightToLeft
               
            }

            collectionViewTryouts.isHidden = arrayChallenge?.count ?? 0 > 0 ? false : true
            viewNoData.isHidden = !collectionViewTryouts.isHidden
        }
    }
    
    // MARK: - View Life Cycle
    override func awakeFromNib() {
        super.awakeFromNib()
        handleLocalization()
        if comeFrom == .clubProfileTryout {
            
            collectionHeightConstraint?.constant = 240
        }  else if comeFrom == .clubProfileCamp {
            collectionHeightConstraint?.constant = 250
        }else{
            collectionHeightConstraint?.constant = 119//190
            
        }
        // Initialization code
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
}

// MARK: - Action
extension ClubProfileSectionTVC {
    @IBAction func actionArrow(_ sender: UIButton) {
        
        if comeFrom == .clubProfileTryout,arrayTryouts?.count ?? 0 > 0 {
            let vc = StoryboardScene.ClubV2.allClubTryoutsVc.instantiate()
            vc.tryOutType = labelSectionTitle.text == "club.expiredTryout".localized ? "past" : "upcoming"
            vc.comeFrom = .seeAllTryouts
            vc.userId = clubId
            ez.topMostVC?.pushVC(vc)
        } else if comeFrom == .clubProfileCamp,arrayCamp?.count ?? 0 > 0 {
            let vc = StoryboardScene.ClubV2.allClubCampVc.instantiate()
            vc.campType = labelSectionTitle.text == "Expired Camps".localized ? "past" : "upcoming"
            vc.userId = clubId
            ez.topMostVC?.pushVC(vc)
        }  else if comeFrom == .clubProfileChallenge,arrayChallenge?.count ?? 0 > 0 {
            let vc = StoryboardScene.ClubV2.allClubChallengesVc.instantiate()
            if labelSectionTitle.text == "club.expiredChallenge".localized{
                vc.comeFrom = .pastNewChallenge
            }else{
                vc.comeFrom = .liveNewChallenge
            }
            vc.challengeType = labelSectionTitle.text == "club.expiredChallenge".localized ? "past" : "upcoming"
            vc.userId = clubId
            ez.topMostVC?.pushVC(vc)
        }
    }
}

// MARK: - Custom Methods
extension ClubProfileSectionTVC {
    
    func registerCell() {
        let identifier = comeFrom == .clubProfileTryout ? clubTryoutsIdentifier : comeFrom == .clubProfileCamp ? clubCampIdentifier : clubChallengeIdentifier
        collectionViewTryouts.register(UINib(nibName: identifier, bundle: nil), forCellWithReuseIdentifier: identifier)
        collectionViewTryouts.register(UINib(nibName: clubExpireChallengeIdentifier, bundle: nil), forCellWithReuseIdentifier: clubExpireChallengeIdentifier)
    }
    
    func handleLocalization() {
        labelNoResult.text = "global_noResultFound".localized
        if L102Language.isRTL {
            btnArroww?.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
    }
    
}

// MARK: - Collectionview Delegate and Datasources
extension ClubProfileSectionTVC:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return comeFrom == .clubProfileTryout ? arrayTryouts?.count ?? 0 : comeFrom == .clubProfileCamp ? arrayCamp?.count ?? 0 : arrayChallenge?.count ?? 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        if comeFrom == .clubProfileTryout {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubTryoutsIdentifier, for: indexPath) as? ClubTryoutCVC else {return UICollectionViewCell()}
            cell.object = arrayTryouts?[indexPath.row]
            cell.viewMainLeadingConstraint.constant = 10
            cell.viewMainTrailingConstraint.constant = 10
            cell.tryClubProfileSection = true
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
        } else if comeFrom == .clubProfileCamp {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubCampIdentifier, for: indexPath) as? ClubCampCVC else {return UICollectionViewCell()}
            cell.object = arrayCamp?[indexPath.row]
            return cell
        } else {
            if labelSectionTitle.text == "club.expiredChallenge".localized{
                guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubExpireChallengeIdentifier, for: indexPath) as? ExpiredChallengeCVCell else {return UICollectionViewCell()}
                cell.object = arrayChallenge?[indexPath.row]
                return cell
            }
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubChallengeIdentifier, for: indexPath) as? ClubChallengesCVC else {return UICollectionViewCell()}
            cell.viewSubmissionVoting.isHidden = labelSectionTitle.text == "club.expiredChallenge".localized
            cell.comeFrom = "LiveChallenge"
            cell.object = arrayChallenge?[indexPath.row]
            cell.updateTimerCallBack = { [weak self] seconds in
                guard let weakSelf = self else{return}
                weakSelf.arrayChallenge?[indexPath.row].seconds = seconds
            }
            return cell
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.frame.size.width - 24
        if comeFrom == .clubProfileTryout {
            return CGSize(width: cellWidth, height: 240)
        }
        if comeFrom == .clubProfileCamp {
            return CGSize(width: cellWidth, height: 250)
        }
        return CGSize(width: cellWidth, height: 140)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        if comeFrom == .clubProfileTryout {
//            let vc = StoryboardScene.ClubV2.TryoutDetailVc.instantiate()
//            vc.tryoutObject = arrayTryouts?[indexPath.row]
//            ez.topMostVC?.pushVC(vc)
          //  guard let vc = R.storyboard.play.gameDetailPlayerViewController() else{return}
            let vc =  StoryboardScene.Play.gameDetailPlayerNewVC.instantiate()
            vc.comeFrom = .clubHome
            vc.gameId = arrayTryouts?[indexPath.row]._id
            vc.titleText = "Tryout Detail".localized
            ez.topMostVC?.pushVC(vc)
        } else  if comeFrom == .clubProfileCamp {
            let vc = StoryboardScene.ClubV2.clubCampDetailVc.instantiate()
            vc.campId = arrayCamp?[indexPath.row]._id
            ez.topMostVC?.pushVC(vc)
            
        } else {
         /*   let vc = StoryboardScene.ClubV2.clubChallengeDetailVc.instantiate()
            vc.isExpired = labelSectionTitle.text == "club.expiredChallenge".localized
            vc.challengeId = arrayChallenge?[indexPath.row]._id
            ez.topMostVC?.pushVC(vc)*/
            
            let vc = StoryboardScene.ClubV2.clubChallengeSubDetailVc.instantiate()
            vc.challengeId = arrayChallenge?[indexPath.item]._id ?? ""
            vc.isExpired = labelSectionTitle.text == "club.expiredChallenge".localized
            ez.topMostVC?.pushVC(vc)
        }
    }
}
