//
//  extensionPersonalProfileViewController.swift
//  Grintafy
//
//  Created by Sierra 4 on 17/07/17.
//  Copyright © 2017 com.example. All rights reserved.
//

import Foundation
import UIKit
import EZSwiftExtensions

//MARK: - Functions
extension PersonalProfileViewController{
    
    //MARK: - configure Profile ImagePicker
    
    func configureProfilePickerView(type : UIImagePickerController.SourceType){
        
        pickerProfileDataSource = ImagePickerDataSource(picker: pickerProfile,allowEditing: true ,sourceType: type   ,aSelectedImageBlock: { (selectedImage) in
            
            self.btnProfilePic.setImage(nil, for: .normal)
            self.imgViewProfile.image = selectedImage
            self.pickerProfile.dismiss(animated: true, completion: nil)
        })
        
    }
    
    //MARK: - Configure Cover ImagePicker
    
    func configureCoverPickerView(type : UIImagePickerController.SourceType){
        pickerCoverDataSource = ImagePickerDataSource(picker: pickerCover,allowEditing: true ,sourceType: type  , aSelectedImageBlock: { (selectedImage) in
            self.imgViewCover.image = selectedImage
            self.pickerCover.dismiss(animated: true, completion: nil)
        })
    }
    
    //MARK: - Choose image action sheet
    func chooseImage(picker :  UIImagePickerController , completion:@escaping actionSheet) {
        
        //SwiftMessages.hide()
        let actionSheetController = UIAlertController(title: "pickerTitle.pleaseSelect".localized, message: nil, preferredStyle: .actionSheet)
        
        let cancelActionButton = UIAlertAction(title: "buttonTitle.cancel".localized , style: .cancel) { action -> Void in
        }
        actionSheetController.addAction(cancelActionButton)
        
        let CameraButton = UIAlertAction(title: "buttonTitle.camera".localized, style: .default) { action -> Void in
            
            CheckPermission.shared.permission(For: .camera, completion: { (bool) in
                if bool {
                    
                    if picker == self.pickerProfile {
                        self.configureProfilePickerView(type: .camera)
                        self.presentVC(self.pickerProfile)
                        
                    }else{
                        self.configureCoverPickerView(type: .camera)
                        self.presentVC(self.pickerCover)
                    }
                }else {
                
                    Alerts.shared.showAlertView(alert: Alert.alert.getLocalised(), message: "alert.TurnOnGallaryPermission".localized, buttonTitles: ["buttonTitle.settings".localized , "buttonTitle.cancel".localized], viewController: self)
                }
            })
        }
        
        
        actionSheetController.addAction(CameraButton)
        
        let GalleryButton = UIAlertAction(title: "pickerTitle.gallary".localized, style: .default) { action -> Void in
            
            CheckPermission.shared.permission(For: .photos, completion: { (bool) in
                if bool {
                    
                    if picker == self.pickerProfile{
                        
                        self.configureProfilePickerView(type: .photoLibrary)
                        
                        self.presentVC(self.pickerProfile)
                        
                    }else{
                        
                        self.configureCoverPickerView(type: .photoLibrary)
                        self.presentVC(self.pickerCover)
                        
                    }
                }else {
                    
                    Alerts.shared.showAlertView(alert: Alert.alert.getLocalised(), message: "alert.TurnOnCameraPermission".localized, buttonTitles: ["buttonTitle.settings".localized , "buttonTitle.cancel".localized], viewController: self)
                }
            })
        }
        actionSheetController.addAction(GalleryButton)
        completion(actionSheetController)
        self.present(actionSheetController, animated: true, completion: nil)
    }
    
    
    func showDatePicker() {
        
        let calendar = NSCalendar.current
        let maxDate =  calendar.date(byAdding: .year, value: -8 , to: Date())
        let minDate = calendar.date(byAdding: .year, value: -60 , to: Date())
        
        DatePickerDialog(showCancelButton: true).show("pickerTitle.selectDOB".localized, doneButtonTitle: "buttonTitle.done".localized, cancelButtonTitle: "buttonTitle.cancel".localized , defaultDate: Date(), minimumDate: minDate, maximumDate: maxDate, datePickerMode: .date , lastText: self.textFeildDOB.text) { (date) in
            if date == nil {
                self.textFeildDOB.text = self.textFeildDOB.text
            } else {
                let dateString = date?.dateToString(format: "dd MMMM, yyyy")
                self.textFeildDOB.text = dateString
            }
        }
    }
}
