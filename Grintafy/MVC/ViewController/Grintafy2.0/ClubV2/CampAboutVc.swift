//
//  CampAboutVc.swift
//  Grintafy
//
//  Created by Balkaran singh on 04/05/24.
//  Copyright © 2024 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class CampAboutVc: UIViewController {
    // MARK: - Outlets
    @IBOutlet weak var collectionViewPost: UICollectionView!
    @IBOutlet weak var labelParticipantTitle: UILabel!
    @IBOutlet weak var labelParticipantCount: UILabel!
    @IBOutlet weak var labelSeatLeftTitle: UILabel!
    @IBOutlet weak var labelSeatCount: UILabel!
    @IBOutlet weak var viewRegister: UIView!
    
    // MARK: - Properties
    let clubPostIdentifier = "CampAboutCVC"
    var comeFrom: Comefrom?
    var campDetailData: CampDetailData?
    
    // MARK: - View Life Cycle
    override func viewDidLoad() {
        super.viewDidLoad()
        registerCell()
        localizationSetup()
       
        // Do any additional setup after loading the view.
    }
    
    override func viewDidAppear(_ animated: Bool) {
        
    }
}

// MARK: - Custom Methods
extension CampAboutVc {
    
    func registerCell() {
        collectionViewPost.register(UINib(nibName: clubPostIdentifier, bundle: nil), forCellWithReuseIdentifier: clubPostIdentifier)
    }
    
    func localizationSetup() {
        labelParticipantTitle.text = "campAbout.participants".localized
        labelSeatLeftTitle.text = "campAbout.seatsLeft".localized
    }
    
    func reloadPost() {
        let totalSeats =  ^campDetailData?.seats?.total
        let joined =  ^campDetailData?.seats?.joined
        let seatsLeft =  totalSeats - joined
        
        labelParticipantCount?.text = ^joined.toString()
        labelSeatCount?.text = ^seatsLeft.toString()
        let registerView = CampRegisterView(frame: CGRect(x: 0, y: 0, width: view.size.width, height: 150))
        registerView.campDetailData = campDetailData
        viewRegister?.addSubview(registerView)
        collectionViewPost?.reloadData()
    }
}

// MARK: - Action
extension CampAboutVc {
   
}

// MARK: - Collectionview Delegate and Datasources
extension CampAboutVc:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout {
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return campDetailData?.images?.sample?.image ?? "" != "" ? 1 : 0
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: clubPostIdentifier, for: indexPath) as? CampAboutCVC else {return UICollectionViewCell()}
        cell.campDetailData = campDetailData
        cell.playVideo = { [weak self] in
          let vc = StoryboardScene.Tryout.playVideoNewVC.instantiate()
            vc.playVideoUrl = ^self?.campDetailData?.images?.sample?.video
            ez.topMostVC?.pushVC(vc)
          //  self?.playVideo(identifier: ^self?.campDetailData?.images?.sample?.video)
        }
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let cellWidth = self.view.frame.size.width-24
        return CGSize(width: cellWidth, height: 230)
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, insetForSectionAt section: Int) -> UIEdgeInsets {
        return UIEdgeInsets(top: 0, left: 12, bottom: 10, right: 12)
    }
}

// MARK: - Service Implementation
extension CampAboutVc {
 
}
