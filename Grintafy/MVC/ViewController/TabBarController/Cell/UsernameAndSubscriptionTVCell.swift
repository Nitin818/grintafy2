//
//  UsernameAndSubscriptionTVCell.swift
//  Grintafy
//
//  Created by admin on 31/01/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit
import EZSwiftExtensions

class UsernameAndSubscriptionTVCell: UITableViewCell {

    @IBOutlet weak var usernameLbl: UILabel!
    @IBOutlet weak var subscriptionView: UIView!
    @IBOutlet weak var subscriptionViewHeightConstraint: NSLayoutConstraint!
    @IBOutlet weak var scrollTV: UITableView!
    @IBOutlet weak var scrollTVBottomConstraint: NSLayoutConstraint!
    
    @IBOutlet weak var gplusIconLeadingConstraint: NSLayoutConstraint!
    
    var data:DiscoverTabData?{
        didSet{
            //  usernameLbl?.text = data?.fullName
            textArray[0].removeAll()
            textArray[0].append(data?.fullName?.uppercased() ?? "")
            scrollTV.reloadData()
            startAutoScroll()
            // if data?.gplus == true{
            subscriptionView?.isHidden = true
            subscriptionViewHeightConstraint?.constant = 0
            scrollTVBottomConstraint?.constant = 0
            //  }
        }
    }
    
    var textArray = [
        "",
        "GOT GRINTA?".localized,
        "SHOW THE GRINTA".localized,
        "PLAY WITH GRINTA".localized,
        "ALWAYS GRINTA".localized]
    
    var timer: Timer?
    var isScrollingDown = true
    var currentIndex = 0
    
    override func awakeFromNib() {
        super.awakeFromNib()
        scrollTV.delegate = self
        scrollTV.dataSource = self
        scrollTV.register(UINib(nibName: "ScrollUsernameTVCell", bundle: nil), forCellReuseIdentifier: "ScrollUsernameTVCell")
        
        if L102Language.isRTL{
            if UIDevice().type == .iPhone14Plus || UIDevice().type == .iPhone15Plus || UIDevice().type == .iPhone16Plus || UIDevice().type == .iPhone15ProMax || UIDevice().type == .iPhone14ProMax || UIDevice().type == .iPhone16ProMax{
                gplusIconLeadingConstraint.constant = 95
            }else{
                gplusIconLeadingConstraint.constant = 80
            }
        }else{
            if UIDevice().type == .iPhone14Plus || UIDevice().type == .iPhone15Plus || UIDevice().type == .iPhone16Plus || UIDevice().type == .iPhone15ProMax || UIDevice().type == .iPhone14ProMax || UIDevice().type == .iPhone16ProMax{
                gplusIconLeadingConstraint.constant = 62
            }else{
                gplusIconLeadingConstraint.constant = 47
            }
        }
    }

    override func setSelected(_ selected: Bool, animated: Bool) {
        super.setSelected(selected, animated: animated)

        // Configure the view for the selected state
    }
    
//    func startAutoScroll() {
//           //timer = Timer.scheduledTimer(timeInterval: 0.04, target: self, selector: #selector(scrollTableView), userInfo: nil, repeats: true)
//        timer = Timer.scheduledTimer(timeInterval: 1.5, target: self, selector: #selector(scrollTableView), userInfo: nil, repeats: true)
//
//       }
       
      /* @objc func scrollTableView() {
           let yOffset = scrollTV.contentOffset.y
           let maxOffset = scrollTV.contentSize.height - scrollTV.frame.height
           
           if isScrollingDown {
               if yOffset < maxOffset {
                   scrollTV.setContentOffset(CGPoint(x: 0, y: yOffset + 1), animated: false)
               } else {
                   isScrollingDown = false
               }
           } else {
               if yOffset > 0 {
                   //scrollTV.setContentOffset(CGPoint(x: 0, y: yOffset - 1), animated: false)
               } else {
                   isScrollingDown = true
               }
           }
       }*/
    
   /* @objc func scrollTableView() {
            let yOffset = scrollTV.contentOffset.y
            let maxOffset = scrollTV.contentSize.height - scrollTV.frame.height

            if yOffset < maxOffset {
                // Normal smooth scrolling
                scrollTV.setContentOffset(CGPoint(x: 0, y: yOffset + 1), animated: false)
            } else {
                // Instantly reset to top when reaching the bottom
                scrollTV.setContentOffset(.zero, animated: true)
//                let indexPath = IndexPath(row: 0, section: 0)
//                scrollTV.scrollToRow(at: indexPath, at: .top, animated: true)


                
            }
        }*/
    
  /*  @objc func scrollTableView() {
        let yOffset = scrollTV.contentOffset.y
        let maxOffset = scrollTV.contentSize.height - scrollTV.frame.height

        if yOffset < maxOffset {
            scrollTV.setContentOffset(CGPoint(x: 0, y: yOffset + 1.5), animated: false)
        } else {
            // Stop timer briefly to allow smooth reset
            timer?.invalidate()

            let indexPath = IndexPath(row: 0, section: 0)
            scrollTV.scrollToRow(at: indexPath, at: .top, animated: true)

            // Restart scrolling after animation completes
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.startAutoScroll()
            }
        }
    }*/
       
//       func stopAutoScroll() {
//           timer?.invalidate()
//           timer = nil
//       }
    
    func startAutoScroll() {
           stopAutoScroll() // Stop any existing timer before starting a new one
        timer = Timer.scheduledTimer(timeInterval: 2.0, target: self, selector: #selector(scrollTableView), userInfo: nil, repeats: true)
       }
       
       @objc func scrollTableView() {
           let totalRows = scrollTV.numberOfRows(inSection: 0)
           let yOffset = scrollTV.contentOffset.y
           let maxOffset = scrollTV.contentSize.height - scrollTV.frame.height
           if currentIndex < totalRows - 1 {
               // Scroll to the next row with animation
               currentIndex += 1
            //   let nextOffset = CGPoint(x: 0, y: scrollTV.contentOffset.y + scrollTV.rowHeight)

               let indexPath = IndexPath(row: currentIndex, section: 0)
               
               
//               UIView.animate(withDuration: 1.2, delay: 0, options: .curveEaseInOut) {
//                   self.scrollTV.scrollToRow(at: indexPath, at: .middle, animated: false)
//               }
               
              // UIView.animate(withDuration: 1.2, delay: 0, options: [.curveEaseInOut], animations: {
                 //  self.scrollTV.setContentOffset(nextOffset, animated: false)

                   //self.scrollTV.setContentOffset(CGPoint(x: 0, y: yOffset + 1.5), animated: false)
                 
               //})
              // self.scrollTV.scrollToRow(at: indexPath, at: .top, animated: true)
               UIView.animate(withDuration: 1) {
                   self.scrollTV.scrollToRow(at: indexPath, at: .top, animated: true)
               }
               
               
//               UIView.animate(withDuration: 0.1, delay: 0, options: [.curveEaseInOut], animations: {
//                   self.scrollTV.contentOffset = CGPoint(x: 0, y: self.scrollTV.rectForRow(at: indexPath).origin.y)
//               })
               
              // scrollTV.scrollToRow(at: indexPath, at: .middle, animated: true)
           } else {
               // Stop scrolling and reset to the top with animation
               stopAutoScroll()
              // DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) { // Wait 1 second before reset
                   self.currentIndex = 0
                   let indexPath = IndexPath(row: self.currentIndex, section: 0)
                   self.scrollTV.scrollToRow(at: indexPath, at: .top, animated: true)
                   
                   // Restart auto-scroll after resetting
               DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                       self.startAutoScroll()
                   }
             //  }
           }
       }
      
      func stopAutoScroll() {
          timer?.invalidate()
          timer = nil
      }
    
    @IBAction func subscriptionClicked(_ sender: UIButton) {
        if Utility.shared.guestLogin() {
            Utility.shared.showGuestLoginPopUp()
            return
        }
        if (UserSingleton.shared.isGrintafyPlus){
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubsibedViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
        }else{
            let vc = StoryboardScene.PremiumAccount.grintafyPremiumSubscriptionViewController.instantiate()
            vc.modalPresentationStyle = .overFullScreen
            ez.topMostVC?.presentVC(vc)
        }
    }
}

extension UsernameAndSubscriptionTVCell:  UITableViewDelegate, UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return textArray.count // Change based on your data
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        if let cell = tableView.dequeueReusableCell(withIdentifier: "ScrollUsernameTVCell", for: indexPath) as? ScrollUsernameTVCell{
            cell.selectionStyle = .none
        //    cell.data = dataDiscover
            if indexPath.row == 0 {
                cell.lblHi.isHidden = false
            }else{
                cell.lblHi.isHidden = true
            }
            if data?.gplus == true{
               // cell.stackBottomConstraint.constant = 0
            }
            cell.lblUsername.text = textArray[indexPath.row]
            return cell
        }
        return UITableViewCell()
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 50
    }
    
}
