//
//  FeaturedVideoCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 25/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class FeaturedVideoCell: UITableViewCell {
    
    @IBOutlet weak var lblFeatured: UILabel!
    
    @IBOutlet weak var cvMedia: UICollectionView!{
        didSet{
            cvMedia.register(UINib(nibName: "FeaturedVideoCVCell", bundle: nil), forCellWithReuseIdentifier: "FeaturedVideoCVCell")
        }
    }
    
    var dataSource:CollectionViewDataSource?
    var items:[FeaturedVideos]?{
        didSet{
            guard let data = items else { return}
            configureCells(data:data)
        }
    }
    
    override func awakeFromNib() {
        super.awakeFromNib()
        if L102Language.isRTL{
            lblFeatured.text = "الفيديوهات المقترحة"
        }
    }
    
    func configureCells(data:[FeaturedVideos]){
       
        dataSource = CollectionViewDataSource(items: data , collectionView: cvMedia, cellIdentifier: "FeaturedVideoCVCell", headerIdentifier: "", cellHeight:150, cellWidth: UIScreen.main.bounds.size.width - 60, configureCellBlock: { (cell, item, indexPath) in
            
            
            if let cell = cell as? FeaturedVideoCVCell , let item = item as?  FeaturedVideos {
                cell.item = item
            }
            
        }, aRowSelectedListener: { [unowned self] (indexPath, cell) in
            self.play(identifier: ^self.items?[indexPath.row].url)
            }, willDisplayCell: nil, scrollViewDelegate:{ [weak self] (scrollView) in

        })
        cvMedia.delegate = dataSource
        cvMedia.dataSource = dataSource
    }
    
    func play(identifier:String){
        
        let vc = StoryboardScene.New.youtubePlayerViewController.instantiate()
        vc.id = identifier
        self.topMostController()?.present(vc, animated: true, completion: nil)
        
//            UIApplication.shared.beginIgnoringInteractionEvents()
//            XCDYouTubeClient.default().getVideoWithIdentifier(identifier) { (video, error) in
//                UIApplication.shared.endIgnoringInteractionEvents()
//                    guard error == nil else {
//                        Alerts.shared.show(alert: Alert.oops.getLocalised(), message: /error?.localizedDescription, type: .info)
//
//                        return
//                    }
//                    AVPlayerViewControllerManager.shared.lowQualityMode = true
//                    AVPlayerViewControllerManager.shared.video = video
//                self.topMostController()?.present(AVPlayerViewControllerManager.shared.controller, animated: true) {
//                        AVPlayerViewControllerManager.shared.controller.player?.play()
//                    }
//                }
            
        }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        
    }
    
    
}
