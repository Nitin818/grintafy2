//
//  SummerCampHeaderViewController.swift
//  Grintafy
//
//  Created by Manpreet Sains on 14/09/22.
//  Copyright © 2022 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions
import ActiveLabel
import SDWebImage
import FaveButton
import AVKit

class SummerCampHeaderViewController: BaseViewController {
    
    @IBOutlet weak var imageViewCountry: UIImageView!
    @IBOutlet weak var imageViewGender: UIImageView!
    @IBOutlet weak var lblGenderCamp: UILabel!
    @IBOutlet weak var lblTimer: UILabel!
    @IBOutlet weak var lblPrice: LabelTitleGreen!
    @IBOutlet weak var lblDateTime: LabelTitle!
    @IBOutlet weak var lblTitle: LabelRadioTitle!
    @IBOutlet weak var lblProgramFor: UILabel!
    @IBOutlet weak var pageControl: UIPageControl!
    @IBOutlet weak var collectionView: UICollectionView!
    
    var arrImages = [INSPhotoViewable]()
    var location : String?
    var isVideo = false
    var isFeed = false
    var collectionDataSource : CollectionViewDataSource?
    var arrayImg = [ActivityImage]()
    var campData:CampDetailData?

    var timer:Timer?
    var secondsLeft:Double = 0{
        didSet{
            
 
            let (days,hours,minutes,seconds) = Utility.shared.timeStringfromDays2(time: TimeInterval(secondsLeft))
            
            if (days > 0){
                
                lblTimer.text = String(format: "%02d",days) + " " + (days > 1 ? "day(s)".localized : "day".localized) + " " + "lefttimer".localized
                
            }else if (days <= 0 && hours > 0){
                
                let hrText = (hours > 1 ? "hr(s)".localized : "hr".localized)
                lblTimer.text = String(format: "%02d",hours) + ":" + String(format: "%02d",minutes) + " " + hrText  + " " + "lefttimer".localized
                
            }else{
                
                
                let mins = "min(s)".localized
                lblTimer.text = String(format: "%02d",minutes) + ":" + String(format: "%02d",seconds) + " " + mins  + " " + "lefttimer".localized
                
            }
            
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()

        initialSetup()
        
    }
    
    func initialSetup() {
        
        if (L102Language.isRTL){
            collectionView.semanticContentAttribute = UISemanticContentAttribute.forceRightToLeft
            if (UserSingleton.shared.isAppOpenedInRTL){
                pageControl.transform = CGAffineTransformMakeScale(-1, 1);
            }
            
        }else{
            collectionView.semanticContentAttribute = UISemanticContentAttribute.forceLeftToRight
            if (UserSingleton.shared.isLanguageChangedInAppSession){
                pageControl.transform = CGAffineTransformMakeScale(-1, 1);
            }
        }
        
        guard let data = campData else {
            return
        }
        
        pageControl.currentPageIndicatorTintColor = AppMode.isDarkMode ? #colorLiteral(red: 0.262745098, green: 0.7882352941, blue: 0.3529411765, alpha: 1) : #colorLiteral(red: 0.3019607843, green: 0.4078431373, blue: 0.2117647059, alpha: 1)
        
        var coverPics:[ActivityImage] = []
        
        data.images?.coverPics?.forEach({ item in
            
            coverPics.append(ActivityImage(type: "image", image: item))
            
        })
        
        ez.runThisAfterDelay(seconds: 1) {
            self.configureCollectionView(arr: coverPics)
        }
        
        let currency = L102Language.isRTL ? ^data.currencyId?.nameAr : ^data.currencyId?.nameEn

        lblPrice.text =  currency + " \(^data.price)"
        lblTitle.text = ^data.title
        let dateAndTime = data.date?.start?.stringToFullDateFormatForChat().toString(format: "dd MMM yyyy hh:mm a",locale: L102Language.isRTL ? Keys.localeAr.rawValue : Keys.localeEN.rawValue)
        lblDateTime.text = dateAndTime
        lblProgramFor.text = "\("Program for".localized) : \(^data.date?.duration)"
        
        imageViewCountry.image = data.location?.nationality?.flag
        lblGenderCamp.text = ENUM_GENDER_TYPE2(rawValue: ^data.filters?.gender)?.getTextToDisplay
        imageViewGender.image = ENUM_GENDER_TYPE2(rawValue: ^data.filters?.gender)?.getIconToDisplay
        
        let endDateSeconds = ^data.date?.join?.stringToFullDateFormatForChat().millisecondsSince1970 / 1000
        let startDateSeconds = Date().millisecondsSince1970 / 1000
        
        debugPrint("start ", startDateSeconds)
        debugPrint("end ", endDateSeconds)
        
        secondsLeft = endDateSeconds - startDateSeconds
        
        if (secondsLeft > 1){
            
            startTimer()
            
        }else{
            
            self.JoiningExpire()
            
        }
    }
    
    // MARK: - Configure collectionViewImagesOrVideo
    func configureCollectionView (arr : [ActivityImage]?) {
        
        self.arrayImg = arr ?? []
        
        pageControl.numberOfPages = ^arr?.count
        collectionView.registerNibCollectionCell(nibName: FeedCollectionImagesCell.className)
        
        collectionDataSource = CollectionViewDataSource(items: arr , collectionView: collectionView, cellIdentifier: CellIdentifiers.FeedCollectionImagesCell.rawValue, headerIdentifier: "", cellHeight:204, cellWidth: collectionView.frame.width, configureCellBlock: { (cell, item, indexPath) in
            
            
            if let cell = cell as? FeedCollectionImagesCell , let item = item as?  ActivityImage {
                cell.configureCell2(model: item , isVideo : item.type == "video")
            }
//
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
  
            if (^arr?[^indexPath.row].type == "video"){
                
                self.play(identifier: ^arr?[^indexPath.row].video)
                
            }else{
                
                guard let cell = self.collectionView.cellForItem(at: indexPath) as? FeedCollectionImagesCell else {return}

                self.showImageViewer(indexPath : indexPath , refernceView : cell, thumbnailImg: cell.imageViewPostPhotos?.image)
                
            }


            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in
                
                let pageWidth: CGFloat = scrollView.frame.width
                if pageWidth > 0 {
                    self?.pageControl?.currentPage = Int((scrollView.contentOffset.x + pageWidth / 2) / pageWidth)
                }
        })
        
        collectionView.delegate   = collectionDataSource
        collectionView.dataSource = collectionDataSource
        collectionView.reloadData()
        
    }

}

extension SummerCampHeaderViewController{
    
    func showImageViewer(indexPath : IndexPath , refernceView : UIView, thumbnailImg: UIImage?) {

        if (^self.arrayImg.count <= 0) {
            return
        }

        //MARK:- Enlarge Image
        self.arrImages = []


        for index in 0..<self.arrayImg.count {
            //imageActivities in self.arrayImg {

            if let img =  self.arrayImg[index].image {

                let imgUrl = URL(string : img)
                let thmbUrl = URL(string: ^self.arrayImg[index].image)

                let img = INSPhoto.init(imageURL: imgUrl  , thumbnailImageURL: thmbUrl)
                let thumbImgCached = SDImageCache.shared.imageFromMemoryCache(forKey: ^thmbUrl?.absoluteString)
                img.thumbnailImage = thumbnailImg != nil ? thumbnailImg : thumbImgCached
                self.arrImages.append(img)
            }
        }

        let index = self.getIndex(^self.arrayImg[indexPath.row].image)
        let currentPhoto = self.arrImages[(index as NSIndexPath).row]

        let galleryPreview = INSPhotosViewController(photos: self.arrImages, initialPhoto: currentPhoto, referenceView: refernceView)

        if let controller = ez.topMostVC  {
            controller.present(galleryPreview, animated: true, completion: nil)
        }

    }
    
    
    func getIndex(_ id : String) -> IndexPath{
        
        var indexPath = IndexPath.init(row: 0, section: 0)
        
        for i in 0..<arrayImg.count {
            
            if(id == arrayImg[i].image) {
                
                indexPath =  IndexPath.init(row: i, section: 0)
                break
                
            }else {
                indexPath = IndexPath.init(row: 0, section: 0)
            }
        }
        return indexPath
    }
    
    func play(identifier:String){
//        UIApplication.shared.beginIgnoringInteractionEvents()
        let videoURL = URL(string: identifier)
        let player = AVPlayer(url: videoURL!)
        let playerViewController = AVPlayerViewController()
        playerViewController.player = player
        ez.topMostVC?.present(playerViewController, animated: true) {
            playerViewController.player!.play()
        }
        
    }
    
}

//MARK:- Timer
extension SummerCampHeaderViewController{
    
    private func startTimer(){
        
       timer?.invalidate()
        
       timer = Timer.scheduledTimer(timeInterval: 1, target: self, selector: #selector(self.updateTime), userInfo: nil, repeats: true)
        
    }
    
    @objc private func updateTime(){
        
        if (secondsLeft > 1){
            
            secondsLeft -= 1
            
        }else{
            
            JoiningExpire()
            
        }
       
    }
    
    private func JoiningExpire(){
        
        timer?.invalidate()
        
        lblTimer.text = "Joining Ended".localized

    }
    
}

//observe offset change according to collection view
extension SummerCampHeaderViewController:SJSegmentedViewControllerViewSource {
    
    func viewForSegmentControllerToObserveContentOffsetChange() -> UIView {
        return self.view
    }
    
}
