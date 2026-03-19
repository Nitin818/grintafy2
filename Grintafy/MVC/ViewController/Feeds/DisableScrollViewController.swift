//
//  DisableScrollViewController.swift
//  Test_demo
//
//  Created by Manpreet Sains on 24/03/21.
//

import UIKit

class DisableScrollViewController: UIViewController {
    @IBOutlet weak var collectionView: UICollectionView!
    
    override func viewDidLoad() {
        super.viewDidLoad()

        collectionView.delegate = self
        collectionView.dataSource = self
        // Do any additional setup after loading the view.
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        NotificationCenter.default.post(name: NSNotification.Name.init(rawValue: "DisableScroll"), object: nil, userInfo: ["value":true])
        
    }
    
//    override func viewdid(_ animated: Bool) {
//        super.viewWillDisappear(animated)
//        
//        NotificationCenter.default.post(name: NSNotification.Name.init(rawValue: "DisableScroll"), object: nil, userInfo: ["value":false])
//        
//    }

  

}

extension DisableScrollViewController:UICollectionViewDelegate,UICollectionViewDataSource,UICollectionViewDelegateFlowLayout{
    
    
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return 4
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        
        return collectionView.dequeueReusableCell(withReuseIdentifier: "cell", for: indexPath)
        
    
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        return CGSize(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
    }
    
}
