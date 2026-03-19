//
//  CreateGroupViewController.swift
//  Grintafy
//
//  Created by sandeep on 14/03/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit
import IBAnimatable
import RxTheme
import TinyConstraints
import RxSwift
import RxCocoa

class CreateGroupViewController: BaseViewController {

    @IBOutlet weak var txtFieldGroupName: AnimatableTextField!
    @IBOutlet weak var imgGroup: UIImageView!
    @IBOutlet weak var imgCamera: UIImageView!
    @IBOutlet weak var btnSelectImage: UIButton!
    @IBOutlet weak var lblScreenTitle: UILabel!
    @IBOutlet weak var btnNext: UIButton!
    @IBOutlet weak var vwHeader: UIView!

    var isForEdit = false
    var groupId: String?
    var groupName: String?
    var groupImageUrl: String?
    var hasImageEdited = false
    weak var delegateEditGroup: EditGroupDelegate?
    var hasSetup = false
    let disposeBag = DisposeBag()

    func setUpTheme() {
        AppMode.isDarkMode ? themeService.switch(.dark) : themeService.switch(.light)

        btnSelectImage.setTitleColor(AppMode.isDarkMode ? #colorLiteral(red: 0.968627451, green: 0.968627451, blue: 0.968627451, alpha: 1) : #colorLiteral(red:0.17, green:0.17, blue:0.17, alpha:1) , for: .normal)

//        btnNext.setBackgroundColor(AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1) , for: .normal)

        themeService.rx
        .bind({ $0.backgroundColor }, to: (view.rx.backgroundColor))
        .bind({ $0.headerViewBackgroundColor }, to: (vwHeader.rx.backgroundColor))
        .bind({ $0.editProfileButtonBackgroundColor }, to: (btnNext.rx.backgroundColor))
        .bind({ $0.headerViewTitleColor }, to: (lblScreenTitle.rx.textColor))
        .bind({ $0.editProfileButtonTitleColor }, to: (txtFieldGroupName.rx.textColor))
            .disposed(by: self.disposeBag)

    }

    override func viewDidLoad() {
        super.viewDidLoad()
        setUpTheme()

        txtFieldGroupName.textAlignment = L102Language.isRTL ? .right : .left
        txtFieldGroupName.placeHolderColor2 = .white
        txtFieldGroupName.placeholderColor = .white
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        if isForEdit && !hasSetup {
            hasSetup = true
            lblScreenTitle.text = "Edit group info".localized
            btnNext.setTitle("Update".localized , for: .normal)
            txtFieldGroupName.text = groupName
            if let imgUser = groupImageUrl, !imgUser.isEmpty {
                imgGroup?.loadImageWithUrl(with: URL(string: imgUser), placeholderImage: nil, options: .highPriority, completed: nil)
            }
        }
    }
    
    @IBAction func addPictureBtnAction(_ sender: Any) {
        CameraGalleryPickerBlock.sharedInstance.isRectangularCropingEnable = false
        CameraGalleryPickerBlock.sharedInstance.pickerImage(pickedListner: { [weak self] (img, _, _, videoUrl) in
            self?.hasImageEdited = true
            self?.imgGroup.image = img
            self?.imgCamera.isHidden = true
            self?.btnSelectImage.isHidden = true
            
        }) { }
    }
    
    @IBAction func nextBtnAction(_ sender: Any) {
        
        let result = Validation.validateGroupInfo(name: txtFieldGroupName.text?.trimmed(), image: imgGroup.image)
        
        switch result {
        case .success:
            if isForEdit {
                apiEditGroupInfo()
                return
            }
            if let inviteVC = R.storyboard.chat.inviteToGroupViewController() {
                ChatGroupDataController.shared.groupName = txtFieldGroupName.text?.trimmed()
                ChatGroupDataController.shared.groupImage = imgGroup.image
                self.pushVC(inviteVC)
            }
            
        case .failure(let str):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
    
    //MARK: APIs
    func apiEditGroupInfo() {
        guard let groupId = groupId else { return }
        let editedName = (groupName == txtFieldGroupName.text?.trimmed()) ? nil : txtFieldGroupName.text?.trimmed()
        
        if editedName == nil && !hasImageEdited {
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: "Please edit info to continue".localized, type: .info)
            return
        }
        
        APIManager.shared.request(withImage: HomeEndPoint.editGroupInfo(groupId: groupId, groupName: editedName), image: hasImageEdited ? imgGroup.image : nil, imageName: "groupImage") {[weak self] (response) in
            self?.handleEditGroup(response: response)
        }
    }
    
    func handleEditGroup(response: Response) {
        
        switch response {
            
        case .success(let data):
            guard let responseObj = data as? EditGroupResponse else { return }
            delegateEditGroup?.didEditInfo(imageUrl: responseObj.groupImage?.original, name: txtFieldGroupName.text?.trimmed())
            self.popVC()
            
        case.failure(let str, let msg):
            Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
        }
    }
}
