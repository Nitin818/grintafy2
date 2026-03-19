//
//  CaptainVSCaptainScroreVardVC.swift
//  Grintafy
//
//  Created by admin on 19/04/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import SquareMosaicLayout
import EZSwiftExtensions
import Alamofire
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class CaptainVSCaptainScroreVardVC: UIViewController {
    
    @IBOutlet weak var imgviewCaptainFirst: GrintafyPlayerCardImageView!
    @IBOutlet weak var imgViewCaptainSecond: GrintafyPlayerCardImageView!
    @IBOutlet weak var pickerViewCaptainFirst: UIPickerView!
    @IBOutlet weak var pickerViewCaptainSecond: UIPickerView!
    
    let gradePickerValues = ["1", "2", "3","4",]
    var gameDetailModel:GameDetailModel?
    var scoreCardArr = [String]()
    
    var pageNo: Int = 1
    var pickerScoreFirstValue = 0
    var pickerScoreSecondValue = 0
    var updateScoreClouser:(()->())?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI(){
        if gameDetailModel?.data?.teamA?.count ?? 0 > 0 {
            imgviewCaptainFirst?.data = gameDetailModel?.data?.teamA?[0].playerId
            imgviewCaptainFirst?.updateProfileImage(^gameDetailModel?.data?.teamA?[0].playerId?.profilePicURL?.thumbnail)
            imgviewCaptainFirst?.shield = ^gameDetailModel?.data?.teamA?[0].playerId?.shield
            imgviewCaptainFirst?.isFemale = ^gameDetailModel?.data?.teamA?[0].playerId?.isFemale
        }
        
        if gameDetailModel?.data?.teamB?.count ?? 0 > 0 {
            
            imgViewCaptainSecond?.data = gameDetailModel?.data?.teamB?[0].playerId
            imgViewCaptainSecond?.updateProfileImage(^gameDetailModel?.data?.teamB?[0].playerId?.profilePicURL?.thumbnail)
            imgViewCaptainSecond?.shield = ^gameDetailModel?.data?.teamB?[0].playerId?.shield
            imgViewCaptainSecond?.isFemale = ^gameDetailModel?.data?.teamB?[0].playerId?.isFemale
        }
        
        pickerViewCaptainFirst?.delegate = self
        pickerViewCaptainSecond?.delegate = self
        pickerViewCaptainFirst?.dataSource = self
        pickerViewCaptainSecond.dataSource = self
        
        pickerViewCaptainFirst?.setValue(UIColor(hexString: "42C55A"), forKeyPath: "textColor")
        pickerViewCaptainSecond?.setValue(UIColor(hexString: "42C55A"), forKeyPath: "textColor")
        
        for i in (0..<100){
            scoreCardArr.append(String(i))
        }
      //  scoreCardArr = ["Apple","Banana","Orange","Grapes","Watermelon"]
        pickerViewCaptainFirst?.reloadAllComponents()
        pickerViewCaptainSecond?.reloadAllComponents()
        
    }
    
    @IBAction func backClick(_ sender: UIButton) {
        self.popVC()
    }
    
    func saveScoreCardApi(){
        if let idd = gameDetailModel?.data?._id{
            APIManager.shared.request(with: HomeEndPoint.saveScoreCard(gameId: idd, teamAScore: String(pickerScoreFirstValue), teamBScore: String(pickerScoreSecondValue)), completion: { [weak self] (response) in
                //  self?.isLoadingMoreData = false
                 self?.handleSaveCardResponse(response: response)
                
            }, loader: (pageNo == 1))
        }
    }
    
    func handleSaveCardResponse(response: Response) {
        switch response {
        case .success(let data):
            guard let scoreData = data as? ScoreCardData else {
                if pageNo > 1 {
                    pageNo -= 1
                }
                return
            }
            if scoreData.data == "done"{
                self.updateScoreClouser?()
                self.popVC()
            }
        
        case .failure(let str, _):
            if pageNo > 1 {
                pageNo -= 1
            }
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    
    @IBAction func didTapSaveScoreCrad(_ sender: UIButton) {
        saveScoreCardApi()
    }
    
}

extension CaptainVSCaptainScroreVardVC: UIPickerViewDelegate, UIPickerViewDataSource {
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
     return scoreCardArr.count
        
    }
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return scoreCardArr[row]
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int){
       // gradeTextField.text = gradePickerValues[row]
       // self.view.endEditing(true)
        if pickerView == pickerViewCaptainFirst{
            pickerScoreFirstValue = Int(scoreCardArr[row]) ?? 0
        }else{
            pickerScoreSecondValue =  Int(scoreCardArr[row]) ?? 0
        }
    }
    
}
