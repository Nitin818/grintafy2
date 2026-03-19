//
//  ExcerciseVideoCell.swift
//  Grintafy
//
//  Created by Pankaj Sharma on 23/04/20.
//  Copyright © 2020 com.example. All rights reserved.
//

import UIKit

class ExcerciseNewCell: UITableViewCell {

    //MARK: - IBOutlets
    
    @IBOutlet weak var tblDesc: UITableView!{
        didSet{
            tblDesc.register(UINib(nibName: "ExcerciseDescCell", bundle: nil), forCellReuseIdentifier: "ExcerciseDescCell")
        }
    }
    
    @IBOutlet weak var imgVideo: UIImageView!
    
    @IBOutlet weak var lblWidth: NSLayoutConstraint!
    @IBOutlet weak var lblExcerciseCount: UILabel!
    
    @IBOutlet weak var heightLabel: NSLayoutConstraint!
    @IBOutlet weak var lblSubheading: UILabel!
    @IBOutlet weak var btnReadMore: UIButton!
    
    @IBOutlet weak var heightReadMore: NSLayoutConstraint!
    
    @IBOutlet weak var lblDuration: UILabel!
    
    var item:Any?{
        didSet{
            guard let mItem = item as? WorkoutDetail else { return }
            lblExcerciseCount.text = L102Language.isRTL ? ^mItem.titleAr : ^mItem.title
          
            lblDuration.text = ^mItem.duration
            imgVideo.loadImageWithUrl(with: URL(string : ^mItem.thumbnail), placeholderImage: nil, options: .highPriority, completed: nil)
            

            if L102Language.isRTL{
                
                if CGFloat((mItem.descriptionAr?.count ?? 0) * 20) > 60{
                    btnReadMore.isHidden = false
                    heightReadMore.constant = 30
                }else{
                    heightReadMore.constant = 0
                    btnReadMore.isHidden = true
                }
            
            }else{
               if CGFloat((mItem.description?.count ?? 0) * 20) > 60{
                    btnReadMore.isHidden = false
                    heightReadMore.constant = 30
                }else{
                    heightReadMore.constant = 0
                    btnReadMore.isHidden = true
                }
            }
            tblDesc.delegate = self
            tblDesc.dataSource = self
            tblDesc.reloadData()
        }
    }
    var reloadBlock:(()->Void)?
    var tblDataSource:TableViewDataSource?
    
    
    override func awakeFromNib() {
        super.awakeFromNib()
         btnReadMore.setTitle("seeMore".localized, for: .normal)
         
    }
    
    override func prepareForReuse() {

    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    var isReadMore = false
    @IBAction func btnActionReadMore(_ sender: Any) {
        guard let mItem = item as? WorkoutDetail else { return }
        isReadMore = !isReadMore
        if isReadMore{
            btnReadMore.setTitle("seeLess".localized, for: .normal)
            if L102Language.isRTL{
                heightLabel.constant = CGFloat((mItem.descriptionAr?.count ?? 0) * 20)
                print(heightLabel)
            }else{
                heightLabel.constant = CGFloat((mItem.description?.count ?? 0) * 20)
                print(heightLabel)
            }
            
        }else{
            heightLabel.constant = 60
            btnReadMore.setTitle("seeMore".localized, for: .normal)
        }

        self.reloadBlock?()
    }
    
    
    
    @IBAction func btnActionPlay(_ sender: Any) {
    }
    
    func getLabelHeight(text: String, width: CGFloat, font: UIFont) -> CGFloat {
        let lbl = UILabel(frame: .zero)
        lbl.frame.size.width = width
        lbl.font = font
        lbl.numberOfLines = 0
        lbl.text = text
        lbl.sizeToFit()
        return lbl.frame.size.height
    }
}

extension ExcerciseNewCell:UITableViewDelegate,UITableViewDataSource{
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        guard let mItem = self.item as? WorkoutDetail else { return 0}
        
        if L102Language.isRTL{
            return ^mItem.descriptionAr?.count
        }else{
            return ^mItem.description?.count
        }
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.dequeueReusableCell(withIdentifier: "ExcerciseDescCell") as! ExcerciseDescCell
        cell.selectionStyle = .none
//        if let mItem = item as? WorkoutDetail{
//            if L102Language.isRTL{
//            cell.lblDesc.text = /mItem.descriptionAr?[indexPath.row]
//              }else{
//                cell.lblDesc.text = /mItem.description?[indexPath.row]
//              }
//        }
        return cell
    }
    
    func tableView(_ tableView: UITableView, willDisplay cell: UITableViewCell, forRowAt indexPath: IndexPath){
        guard let cell = cell as? ExcerciseDescCell else { return }
    
        if let mItem = item as? WorkoutDetail{
                   if L102Language.isRTL{
                    
                         cell.lblDesc.text = ^mItem.descriptionAr?[indexPath.row]
                    
                  
                     }else{
                   
                       cell.lblDesc.text = ^mItem.description?[indexPath.row]
                     
            }
        }
    }
    
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat{
        return 20
    }
}
