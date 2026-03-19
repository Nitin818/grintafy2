//
//  RegistrationAddSkillsViewController.swift
//  Grintafy
//
//  Created by CBL-Mac-017 on 18/08/23.
//  Copyright © 2023 com.example. All rights reserved.
//

import UIKit

class RegistrationAddSkillsViewController: TechnicalSkillViewController {

    // MARK: - Outlets
    @IBOutlet weak var buttonSave: UIButton!
    @IBOutlet weak var stackViewSkills: UIStackView!
    @IBOutlet weak var labelRatingTitle: UILabel!
    
    @IBOutlet weak var lblShieldCount: UILabel!
    @IBOutlet weak var imageViewCreator: GrintafyPlayerCardImageView!
    @IBOutlet weak var imageViewReceiver: GrintafyPlayerCardImageView!
    
    @IBOutlet var labelSliderCount: [UILabel]!
    // MARK: - Properties
    var avgRating:Double = 0.0
    var delegate2:RegistrationSelectPositionsViewControllerDelegate?
    var comeFrom = ""
    var stats: Stats?
    var position: Position?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        handleLocalization()
        setupUI()
    }
    
    override func viewDidLayoutSubviews() {

    }

    override func setupUI() {
                
        sliderTechSkills.forEach { slider in
            
            slider.delegate = self
            slider.maxLabelFont = UIFont(name: AppFontName.bold.get(), size: 14.0)!
            slider.enableStep = true
//            slider.labelPadding = -20
            slider.selectedHandleDiameterMultiplier = 1
            let lblMin = UILabel(x: 12, y: slider.frame.size.height , w: 20, h: 20)
            lblMin.text = "0"
            lblMin.tag = 68
            lblMin.textColor = .white
            lblMin.font = UIFont(name: AppFontName.normal.get(), size: 12.0)
            slider.addSubview(lblMin)
            
            let lblMax = UILabel(x: view.frame.size.width - 120, y: slider.frame.size.height , w: 20, h: 20)
            lblMax.text = "100"
            lblMax.tag = 69
            lblMax.textColor = .white
            lblMax.font = UIFont(name: AppFontName.normal.get(), size: 12.0)
            slider.addSubview(lblMax)
            
            if L102Language.isRTL {
                slider.transform = CGAffineTransform(scaleX: -1, y: 1)
                lblMax.transform = CGAffineTransform(scaleX: -1, y: 1)
                slider.changeMaxLabelRotation()
            }
        }
        _ = collectionStackViews?.map({ $0.isHidden = true})
                
        autoFillData()
    }
    
    override func autoFillData(){
     
        self.selctedIndex = 0
        self.selctedIndex = 1
        
        
        if UserSingleton.shared.menuModal?.dataEnter == true{
            self.speed = stats?.speed?.toDouble() ?? 0
            self.shooting = stats?.shooting?.toDouble() ?? 0
            self.dribbling = stats?.dribbling?.toDouble() ?? 0
            self.passing = stats?.passing?.toDouble() ?? 0
            self.attitude = stats?.attitude?.toDouble() ?? 0
            self.defence = stats?.defence?.toDouble() ?? 0
            self.goalKeeping = stats?.goalKeeping?.toDouble() ?? 0
            self.stamina = stats?.stamina?.toDouble() ?? 0
            
        //    let positionss = UserSingleton.shared.loggedInUser?.data?.position
            self.primaryPositionCode = position?.primary?.codeEn
            self.secondaryPositionCode = position?.secondary?.codeEn
        }
        
        self.collectionStackViews?[0].isHidden = !(primaryPositionCode == "CB" || primaryPositionCode == "RB" || primaryPositionCode == "LB" || secondaryPositionCode == "CB" || secondaryPositionCode == "RB" || secondaryPositionCode == "LB")
        self.collectionStackViews?[1].isHidden = !(primaryPositionCode == "GK" || secondaryPositionCode == "GK")
 
        let visibleCount = stackViewSkills.subviews.filter({$0.isHidden == false}).count
//        stackViewSkills.spacing = visibleCount == 8 ? -20 : visibleCount == 7 ? -12 : -4

        //these values will always not nil because they set automatic when user land on this screen
        
   
        
        sliderTechSkills.first(where: {$0.tag == 0})?.selectedMaxValue = self.speed * 20
        sliderTechSkills.first(where: {$0.tag == 1})?.selectedMaxValue = self.shooting * 20
        sliderTechSkills.first(where: {$0.tag == 2})?.selectedMaxValue = self.dribbling * 20
        sliderTechSkills.first(where: {$0.tag == 3})?.selectedMaxValue = self.passing * 20
        sliderTechSkills.first(where: {$0.tag == 4})?.selectedMaxValue = self.stamina * 20
        sliderTechSkills.first(where: {$0.tag == 5})?.selectedMaxValue = self.attitude * 20
        
        
//        if (self.profile?.defence != nil){
        if (self.stats?.defence != nil){
            sliderTechSkills.first(where: {$0.tag == 6})?.selectedMaxValue = self.defence * 20
            labelSliderCount[6].text = "\((self.defence * 20).toInt)"
        }else{
            sliderTechSkills.first(where: {$0.tag == 6})?.selectedMaxValue = 60
        }
//        if (self.profile?.goalKeeping != nil){
        if (self.stats?.goalKeeping != nil){
            sliderTechSkills.first(where: {$0.tag == 7})?.selectedMaxValue = self.goalKeeping * 20
            labelSliderCount[7].text = "\((self.goalKeeping * 20).toInt)"
        }else{
            sliderTechSkills.first(where: {$0.tag == 7})?.selectedMaxValue = 60
        }

        labelSliderCount[0].text = "\((self.speed * 20).toInt)"
        labelSliderCount[1].text = "\((self.shooting * 20).toInt)"
        labelSliderCount[2].text = "\((self.dribbling * 20).toInt)"
        labelSliderCount[3].text = "\((self.passing * 20).toInt)"
        labelSliderCount[4].text = "\((self.stamina * 20).toInt)"
        labelSliderCount[5].text = "\((self.attitude * 20).toInt)"
        
        var total = 0
        for slider in sliderTechSkills{
            total += Int(Double(slider.selectedMaxValue))
        }
        var count = 0
        if let collections = collectionStackViews{
            for (indexx , value11) in collections.enumerated(){
                if value11.isHidden
                {
                    count += 1
                    if self.collectionStackViews?[0].isHidden == true{
                        total -= Int(sliderTechSkills[6].selectedMaxValue)
                    }
                    if self.collectionStackViews?[1].isHidden == true{
                        total -= Int(sliderTechSkills[7].selectedMaxValue)
                    }
                }
            }
        }
       /* for stack in collectionStackViews ?? []{
            if stack.isHidden
            {
                count += 1
            }
        }*/
        labelAverage.text = "\("Overall Rating".localized) - \(Int(total)/(sliderTechSkills.count - count))"
      //  avgRating = Double((Int(total)/(sliderTechSkills.count - count))/20)
        
        avgRating = Double((Int(total)/(sliderTechSkills.count - count))) / 20
        
        lblShieldCount?.text = "\(Int(total)/(sliderTechSkills.count - count))"

        
    }
    
    override func rangeSeekSlider(_ slider: RangeSeekSlider, didChange minValue: CGFloat, maxValue: CGFloat) {
        
        let value = slider.tag
        labelSliderCount[value].text = "\(maxValue)".toInt()?.toString
        
        switch value {
        case 0 :self.speed     =  Double(maxValue)/20
        case 1 :self.shooting  =  Double(maxValue)/20
        case 2 :self.dribbling =  Double(maxValue)/20
        case 3 :self.passing   =  Double(maxValue)/20
        case 4 :self.stamina   =  Double(maxValue)/20
        case 5 :self.attitude  =  Double(maxValue)/20
        case 6 :self.defence   =  Double(maxValue)/20
        case 7 :self.goalKeeping  = Double(maxValue)/20
            
        default :break
        }
        var total = 0
        for slider in sliderTechSkills{
            total += Int(Double(slider.selectedMaxValue))
        }
        var count = 0
        
        
        if let collections = collectionStackViews{
            for (indexx , value11) in collections.enumerated(){
                if value11.isHidden
                {
                    count += 1
                    if self.collectionStackViews?[0].isHidden == true{
                        total -= Int(sliderTechSkills[6].selectedMaxValue)
                    }
                    if self.collectionStackViews?[1].isHidden == true{
                        total -= Int(sliderTechSkills[7].selectedMaxValue)
                    }
                }
            }
        }

        
       /* for stack in collectionStackViews ?? []{
            if stack.isHidden{
                count += 1
            }
        }*/
        labelAverage?.text = "\("Overall Rating".localized) - \(Int(total)/(sliderTechSkills.count - count))"
//        avgRating = Double((Int(total - (60 * count))/(sliderTechSkills.count - count))/20)
        
        avgRating = Double((Int(total)/(sliderTechSkills.count - count))) / 20

        
        lblShieldCount?.text = "\(Int(total)/(sliderTechSkills.count - count))"

    }

    @IBAction func didTapAddSkills(_ sender: UIButton) {
        
//        self.delegate2?.didCompleteSkills()

        apiAddSkillsAndPosition()
        
    }
    
    func apiAddSkillsAndPosition(){
        
        let router = LoginEndpoint.addPositionAndSkills(speed: String(speed), shooting: String(shooting), dribbling: String(dribbling), goalKeeping: ^self.collectionStackViews?[1].isHidden ? nil : String(self.goalKeeping), defense: ^self.collectionStackViews?[0].isHidden ? nil : String(self.defence), passing: String(passing), stamina: String(stamina), attitude: String(attitude), primary: primaryPositionId, secondary: secondaryPositionId,avgRating: avgRating)
        
        APIManager.shared.request(with: router, completion:  { [weak self] (response) in
            
            switch response {
                
            case .success(let data):
                guard let skillData = data as? Profilemodel, let list = skillData.data else {return}
                self?.stats?.stamina = String(list.stamina ?? 0)
                self?.stats?.speed = String(list.speed ?? 0)
                self?.stats?.shooting = String(list.shooting ?? 0)
                self?.stats?.dribbling = String(list.dribbling ?? 0)
                self?.stats?.passing = String(list.passing ?? 0)
                self?.stats?.defence = String(list.defense ?? 0)
                self?.stats?.attitude = String(list.attitude ?? 0)
                self?.stats?.goalKeeping = String(list.goalKeeping ?? 0)
                if self?.comeFrom == "Postion"{
                    self?.position = list.position
                    self?.delegate2?.didUpdatePosition(Position: list.position)
                   // UserSingleton.shared.loggedInUser?.data?.position = list.position
                }
                //UserSingleton.shared.loggedInUser?.data?.stamina = Int(list.stamina ?? 0)
                UserSingleton.shared.menuModal?.dataEnter = true
                self?.delegate2?.didUpdateRating(rating: Float(self?.avgRating ?? 0.0))
                self?.delegate2?.didCompleteSkills()
                
                break
                
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
    }
    
    func handleLocalization() {
        buttonSave.setTitle("Save".localized, for: .normal)
        labelRatingTitle.text = "position.ratingUsedtitle".localized
        imageViewReceiver.image = UIImage.image(with: UIColor(red: 60/255, green: 180/255, blue: 82/255, alpha: 1))

       // imageViewReceiver.image = UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1))
        imageViewReceiver.backgroundColor = UIColor(r: 60/255, g: 180/255, b: 82/255, a: 1)
        imageViewReceiver.data = ManualImageData(image: UIImage.image(with: UIColor(red: 60/255, green: 180/255, blue: 82/255, alpha: 1)), isFemale: false, frame: "male")
//        imageViewReceiver.data = ManualImageData(image: UIImage.image(with: #colorLiteral(red: 0.1529411765, green: 0.1529411765, blue: 0.1529411765, alpha: 1)), isFemale: false, frame: "male")
        
        
      let userData = UserSingleton.shared.myProfileData
        imageViewCreator.data = userData
        imageViewCreator.updateProfileImage(userData?.profilePicUrl?.thumbnail)
        imageViewCreator?.shield = userData?.profilePicUrl?.shield
        if let femalee = userData?.profilePicUrl?.isFemale{
            imageViewCreator?.isFemale = femalee
        }else{
            imageViewCreator?.isFemale = false
        }
        
    }
}
