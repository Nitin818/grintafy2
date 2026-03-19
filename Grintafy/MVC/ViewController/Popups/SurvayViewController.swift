//
//  SurvayViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 11/05/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions


enum ENUM_SURVEY_TYPE:String{
    case choices = "choices"
    case short = "short"
    case slider = "slider"
    case closed = "closed"
}

struct SurveySubmit:Codable{
    var questionId:String?
    var answer:String?
    var type:String?
    var answerId:String?
}

protocol SurvayViewControllerDelegate:AnyObject{
    
    func didCompleteSurvey()
    
}

class SurvayViewController: BaseViewController {
    
  
    
    @IBOutlet weak var viewBackground2: UIView!
    @IBOutlet weak var viewBackground: UIView!
    @IBOutlet weak var viewSurveyCompletionPopup: UIView!
    @IBOutlet weak var viewSurvey: UIView!
    @IBOutlet weak var viewPopup: ViewPopupBackground!
    @IBOutlet weak var widthConstraintSurvayCompletion: NSLayoutConstraint!
    @IBOutlet weak var viewSurvayCompletion: UIView!
    @IBOutlet weak var lblSurvayTitle: LabelRadioTitle!
    @IBOutlet weak var lblCompletedQuestionsCount: LabelRadioTitle!
    @IBOutlet weak var lblTotalQuestions: LabelRadioTitle!
    
    var survey:Survey?
    var currentQuestion:Int = 0
    var TotalQuestions:Int{
        get {return ^survey?.questions?.count}
    }
    var delegate:SurvayViewControllerDelegate?
    
    override func viewDidLoad() {
        super.viewDidLoad()

        
        self.setUI()
        
        let tapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(self.didTapBackgroundSurvey(tapGestureRecognizer:)))
        self.viewBackground.addGestureRecognizer(tapGestureRecognizer)
        
        let tapGestureRecognizer2 = UITapGestureRecognizer(target: self, action: #selector(self.didTapBackgroundSurveyCompletion(tapGestureRecognizer:)))
        self.viewBackground2.addGestureRecognizer(tapGestureRecognizer2)
    }
    
    @objc func didTapBackgroundSurvey(tapGestureRecognizer: UITapGestureRecognizer){
     
        self.dontShowSurvey()
        
    }
    
    @objc func didTapBackgroundSurveyCompletion(tapGestureRecognizer: UITapGestureRecognizer){
        
        self.closeScreen()
        
    }
    
    func setUI(){
             
        
        
        self.viewSurvey.isHidden = false
        self.viewSurveyCompletionPopup.isHidden = true
        
        if L102Language.isRTL{
        lblTotalQuestions.removeFromSuperview()
        (lblCompletedQuestionsCount.superview as? UIStackView)?.insertArrangedSubview(lblTotalQuestions, at: 0)
        }
        
        lblTotalQuestions.text = TotalQuestions.toString
        
        lblSurvayTitle.text = ^survey?.name
        
        survey?.questions?.last?.isLastQuestion = true
        
        ez.runThisAfterDelay(seconds: 0.1) {
            
            self.survey?.questions?.reversed().forEach({ question in
                
                switch ENUM_SURVEY_TYPE.init(rawValue: ^question.type) ?? .choices{
                    
                case .choices:
                    let view = SurvayChoices.instanceFromNib()
                    view.frame = self.viewPopup.frame
                    view.question = question
                    view.delegate = self
                    self.viewSurvey.addSubview(view)
                    break
                case .closed:
                    let view = SurvayChoices.instanceFromNib()
                    view.frame = self.viewPopup.frame
                    view.question = question
                    view.delegate = self
                    self.viewSurvey.addSubview(view)
                    break
                case .short:
                    let view = SurvayDescription.instanceFromNib()
                    view.frame = self.viewPopup.frame
                    view.question = question
                    view.delegate = self
                    self.viewSurvey.addSubview(view)
                    break
                case .slider:
                    let view = SurvaySlider.instanceFromNib()
                    view.frame = self.viewPopup.frame
                    view.question = question
                    view.delegate = self
                    self.viewSurvey.addSubview(view)
                    
                    break
                }
                
            })
            
        }
        
        
        
        updateProgress()
    }
    
    
    @IBAction func didTapClose(_ sender: Any) {
        
        self.dontShowSurvey()
        
        
    }
    
    func updateProgress(){
        
        currentQuestion += 1
        
        lblCompletedQuestionsCount.text = "\(currentQuestion)/"
        
        let fullProgressWidth = ^viewSurvayCompletion.superview?.frame.width
        let singleProgressWidth = fullProgressWidth/TotalQuestions.toCGFloat
        
        if (widthConstraintSurvayCompletion.constant < fullProgressWidth){
            
            widthConstraintSurvayCompletion.constant += singleProgressWidth
            
        }
        
        
    }
    
}

extension SurvayViewController:SurveyDelegates{
    
    func didTapSkip(question: SurveyQuestion?,view:UIView) {
                
        if (^question?.isLastQuestion){
            
            //send api response
            submitSurvey()
            
        }else{
            
            updateProgress()
            view.isHidden = true
            
        }
        
    }
    
    func didTapNext(question: SurveyQuestion?,view:UIView) {
        
        
        if (^question?.isLastQuestion){
            
            //send api response
            submitSurvey()
            
        }else{
            
            updateProgress()
            view.isHidden = true
            
        }
    }
    
    func dontShowSurvey(){
        
        UtilityFunctions.showActionSheetWithStringButtons2(message:"Are you sure you want to close this survey?".localized,buttons: ["Yes".localized,"Don't Show Again".localized]) { btnString in
            
            switch btnString{
                
            case "Yes".localized:
                
                self.apiCloseSurvey()
                
                break
                
            case "Don't Show Again".localized:
                
                self.apiDontShowSurvey()
                
                break
                
            default:
                break
                
            }
            
        }
        
    }
    
    func showSurveyCompletion(){
        
        self.viewSurvey.isHidden = true
        self.viewSurveyCompletionPopup.isHidden = false
        
    }

    
}

//MARK: - API
extension SurvayViewController{
    
    func submitSurvey(){
        
        self.view.endEditing(true)
        
        let totalSkips = survey?.questions?.filter({/$0.isSkip}).count
        
        if (totalSkips == TotalQuestions){
            
            self.dontShowSurvey()
            
        }else{
            
            self.submitRequest()
            
        }
        
    }
    
    func submitRequest(){
        
        var arrayOfSubmit:[SurveySubmit] = []
        
        survey?.questions?.forEach({ question in
            
            if (question.isSkip ?? false == false){
                
                switch ENUM_SURVEY_TYPE.init(rawValue: ^question.type) ?? .choices{
                    
                case .choices,.closed:
                    
                    let answerObj = SurveySubmit(questionId: question._id, answer: ^question.answers?.first(where: {$0._id == question.userAnswer})?.name, type: ^question.type, answerId: question.userAnswer)
                    arrayOfSubmit.append(answerObj)
                    
                    break
                    
                case .slider:
                    
                    let answerObj = SurveySubmit(questionId: question._id, answer: ^question.userAnswer, type: ^question.type, answerId: nil)
                    arrayOfSubmit.append(answerObj)
                    break
                case .short:
                    
                    let answerObj = SurveySubmit(questionId: question._id, answer: ^question.userAnswer, type: ^question.type, answerId: nil)
                    arrayOfSubmit.append(answerObj)
                    break
                    
                    
                }
                
            }
           
        })
                
        var json:String?
        do {
            let encodedData = try JSONEncoder().encode(arrayOfSubmit)
            json = String(data: encodedData,
                                 encoding: .utf8)
                
        }catch let error{
            debugPrint(error)
        }
        
        guard let jsonRequest =  json else {return}
        
        debugPrint(jsonRequest)
        
        let router = DiscoverPlayerEndPoint.surveySubmit(surveyId: survey?._id, submits: jsonRequest)
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in

            switch response {

            case .success(let responseValue):

                self?.showSurveyCompletion()

              break

            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        }, loader: true)
        
    }
    
    func apiDontShowSurvey(){
        
        
        let router = DiscoverPlayerEndPoint.dontShowSurvey(surveyId: survey?._id, feedType: "Survey")
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
//                Alerts.shared.show(alert: Alert.success.getLocalised(), message: "This survey will not show again".localized, type: .info)
                self?.closeScreen()

              break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    func apiCloseSurvey(){
        
        
        let router = DiscoverPlayerEndPoint.closeSurvey(surveyId: survey?._id)
        
        APIManager.shared.request(with: router , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(let responseValue):
                
                self?.closeScreen()

              break
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
            
        }, loader: true)
        
    }
    
    func closeScreen() {
        
        self.dismiss(animated: false, completion: {
            self.delegate?.didCompleteSurvey()
        })
        
    }
    
}
