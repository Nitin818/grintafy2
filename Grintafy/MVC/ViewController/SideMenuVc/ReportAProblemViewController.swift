//
//  ReportAProblemViewController.swift
//  Grintafy
//
//  Created by OSX on 01/11/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import UIKit
//import GrowingTextView

class ReportAProblemViewController: BaseViewController  , GrowingTextViewDelegate{
    
    //MARK: - Outlets
    @IBOutlet weak var txtFieldTitle: UITextField?
    @IBOutlet weak var txtViewDescription: GrowingTextView?
    @IBOutlet weak var imgViewAttachment: UIImageView?
    @IBOutlet weak var btnAddAttachment: UIButton?
    @IBOutlet var txtEmail: UITextField!
    
    //MARK:- Properties
    var dictAttachment :  [String : Any]?
    var originalValue = ""
    
    //MARK: - Life Cycle Functions

    override func viewDidLoad() {
        super.viewDidLoad()
        
        txtViewDescription?.textColor = AppMode.isDarkMode ? UIColor.white : UIColor.color_bg_new
        
        txtFieldTitle?.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        txtEmail.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
        txtViewDescription?.superview?.borderColor = AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        txtViewDescription?.placeholderColor =  AppMode.isDarkMode ? UIColor(red: 255/255, green: 255/255, blue: 255/255, alpha: 0.05) : UIColor.lightGray.withAlphaComponent(0.4)
        
        
        txtFieldTitle?.text = ""
        txtViewDescription?.text = ""
        automaticallyAdjustsScrollViewInsets = false
        txtViewDescription?.placeholder = L102Language.isRTL == true ? "اكتب وصف للمشكلة" : "EnterDescription".localized
        
        if L102Language.isRTL {
            txtEmail.textAlignment = .right
            txtFieldTitle?.textAlignment = .right
            txtViewDescription?.textAlignment = .right
            
        } else {
            txtEmail.textAlignment = .left
            txtFieldTitle?.textAlignment = .left
            txtViewDescription?.textAlignment = .left
        }

        if let email = UserSingleton.shared.loggedInUser?.data?.email , !email.isEmpty {
//            txtEmail.text = email
//            txtEmail.isUserInteractionEnabled = false
        }
        
        self.addBottomView()
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
        setupGrowingTxtView()
    }
    
    func setupGrowingTxtView() {
        
        txtViewDescription?.maxHeight = (Screen.HEIGHT / 3.5)
    }
    
    
    //MARK: - Functions
    func Validate() -> Valid {
        
        let value : Valid = Validation.sharedInstance.validate(help : txtFieldTitle?.text?.trim() , description: txtViewDescription?.text.trim(), email: txtEmail.text?.trim())
        
        return value
    }
    
    //MARK: - Api Upload Image & Video & Post
    func apiUploadImageOrVideo(img  : UIImage?) {
        
        APIManager.shared.request(withImage: HomeEndPoint.uploadImageOrVideo, image: img , imageName: "imageToUpload", completion: { [self](response) in
            
            switch response {
                
            case .success(let responseValue):
                guard let model = responseValue  as? UploadImageOrVideoModel else {return}
                
                var dict = [String : Any]()
                dict["original"]  = model.data?.original
                dict["thumbnail"] = model.data?.thumbnail
                self.dictAttachment = dict
                originalValue = model.data?.original ?? ""
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }
        })
    }

    
    //MARK: - Api Function - Report
    func apiReportOrHelp() {
        
        var attchmentImageJson : String?
        
        if  dictAttachment != nil {
            
            if let attachment = dictAttachment {
                
            attchmentImageJson = toJSON(dict: attachment)
                
            }else {
                
                attchmentImageJson = nil
            }
            
        } else {
            
            attchmentImageJson = nil
        }
        

        APIManager.shared.request(with:HomeEndPoint.reportOrHelp(title: txtFieldTitle?.text?.trim(), description: txtViewDescription?.text.trim(), attachment: originalValue /*attchmentImageJson != nil ?attchmentImageJson : nil*/, email: txtEmail.text?.trim()) , completion: { [weak self] (response) in
            
            switch response {
                
            case .success(_):
                
                self?.txtFieldTitle?.text = ""
                self?.txtViewDescription?.text = ""
                self?.imgViewAttachment?.image = nil
                self?.dictAttachment = nil
                self?.btnAddAttachment?.setTitle("+" , for: .normal)
                self?.originalValue = ""
                Alerts.shared.show(alert: Alert.success.getLocalised() , message: "alertReportSuceess".localized, type: .info)
                
            case.failure(let str, let msg):
                Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str, type: .info)
            }
            }, loader: true)
    }
    
    func textViewDidChangeHeight(_ textView: GrowingTextView, height: CGFloat) {
        UIView.animate(withDuration: 0.2) {
            self.view.layoutIfNeeded()
        }
    }
  
    @IBAction func btnActionAddAttachment(_ sender: UIButton) {
        
        
        self.view.endEditing(true)
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { (img, _, _, videoUrl) in
            
            sender.setTitle("" , for: .normal)
            self.imgViewAttachment?.image = img
            self.apiUploadImageOrVideo(img: img)
        }) { }
    }
    
    @IBAction func btnActionSubmit(_ sender: UIButton) {
        
        let value = Validate()
        switch value {
            
        case .success:
            
            apiReportOrHelp()
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised() , message: ^str , type: .info)
            
        }
    }
}


    

