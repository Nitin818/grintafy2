//
//  WorkoutVC.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 23/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class WorkoutVC: UIViewController {
    
    @IBOutlet weak var lblCategories: UILabel!
    //MARK: - IBOutlets
    @IBOutlet weak var btnFeatured: UIButton!
    @IBOutlet weak var imgHeader: UIImageView!
    @IBOutlet weak var lblHeader: UILabel!
    @IBOutlet weak var lblTopExcerciseCount: UILabel!
    @IBOutlet weak var tblExcercise: UITableView!{
        didSet{
            tblExcercise.register(UINib(nibName: "DiscoverWorkoutCell", bundle: nil), forCellReuseIdentifier: "DiscoverWorkoutCell")
        }
    }
    
    var dataSource:TableViewDataSource?
    var items = [Workouts]()
    
    //MARK: - Life Cycle Methods
    override func viewDidLoad() {
        super.viewDidLoad()
        if L102Language.isRTL{
            lblCategories.text = "التصنيفات"
            btnFeatured.setTitle("التمارين المقترحة", for: .normal)
        }
        loadData()
    }
    
    func loadData(){
        if let path = Bundle.main.path(forResource: "workoutsNew", ofType: "json") {
            do {
                let data = try Data(contentsOf: URL(fileURLWithPath: path), options: .mappedIfSafe)
                  
                let workout = try JSONDecoder().decode(WorkoutModel.self, from: data)
                self.items = workout.categories ?? []
                if self.items.count > 3 {
                    
                }
                imgHeader.loadImageWithUrl(with: URL(string : ^self.items[3].coverImage), placeholderImage: nil, options: .highPriority, completed: nil)
                
                lblHeader.text = L102Language.isRTL ? "تمارين اليوم" : "Today's Workouts".localized
                
                
                if L102Language.isRTL{
                    lblTopExcerciseCount.text = "\(^self.items[3].workouts?.count)" + " تمرين"
                }else{
                    
                    lblTopExcerciseCount.text = "\(^self.items[3].workouts?.count)" + " Excercises"
                }
                configureTableView()
              } catch {
                   // handle error
              }
        }
    }
    
    func configureTableView(){
        dataSource = TableViewDataSource(items: items, tableView: tblExcercise, cellIdentifier: "DiscoverWorkoutCell", configureCellBlock: { (cell, item, indexpath) in
            guard let mCell = cell as? DiscoverWorkoutCell else { return }
            mCell.item = item
        }, aRowSelectedListener: { (index, cell) in
            guard let mCell = cell as? DiscoverWorkoutCell else { return }
            let vc = StoryboardScene.DiscoverWorkouts.workoutDetails.instantiate()
            vc.workoutData = self.items[index.row]
            if index.row == 3{
                vc.shouldShowFeatured = true
            }
            self.pushVC(vc)
        }, willDisplayCell: { (index, cell, item) in
            
        }, viewforHeaderInSection: nil)
        tblExcercise.delegate = dataSource
        tblExcercise.dataSource = dataSource
    }
    
    
    @IBAction func btnActionHeader(_ sender: Any) {
        let vc = StoryboardScene.DiscoverWorkouts.workoutDetails.instantiate()
        if self.items.count > 3{
            vc.workoutData = self.items[3]
            vc.shouldShowFeatured = true
            self.pushVC(vc)
        }
       
    }
    
}
