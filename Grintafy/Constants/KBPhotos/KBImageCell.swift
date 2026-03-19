//
//  KBImageCell.swift
//  Grintafy
//
//  Created by Apple on 20/08/19.
//  Copyright © 2019 com.example. All rights reserved.
//

import UIKit

class KBImageCell: UICollectionViewCell {
    
    let imgView: UIImageView = {
        let side = (UIScreen.main.bounds.width - 2)/3
        let imgV = UIImageView(frame: CGRect(origin: .zero, size: CGSize(width: side, height: side)))
        imgV.contentMode = .scaleAspectFill
        return imgV
    }()
    
    let overlay: UIImageView = {
        let imgV = UIImageView(image: #imageLiteral(resourceName: "ic_selected"))
        imgV.contentMode = .center
        imgV.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        return imgV
    }()
    
    let lblTimeDuration: UILabel = {
        let lbl = UILabel()
        lbl.textColor = .white
        lbl.font = R.font.circularStdBook(size: 12)
        lbl.backgroundColor = UIColor.black.withAlphaComponent(0.4)
        return lbl
    }()
    
    func setUp() {
        contentView.clipsToBounds = true
        contentView.addSubview(imgView)
        contentView.addSubview(overlay)
        contentView.addSubview(lblTimeDuration)
        applyFullViewConstraint(subView: imgView)
        applyFullViewConstraint(subView: overlay)
        applyConstaintBottomTrailing(subView: lblTimeDuration)
    }
    
    private func applyFullViewConstraint(subView: UIView) {
        subView.translatesAutoresizingMaskIntoConstraints = false
        let w = subView.widthAnchor.constraint(equalTo: contentView.widthAnchor, multiplier: 1, constant: 0)
        let h = subView.heightAnchor.constraint(equalTo: contentView.heightAnchor, multiplier: 1, constant: 0)
        let x = subView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor)
        let y = subView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor)
        NSLayoutConstraint.activate([w, h, x, y])
    }
    
    private func applyConstaintBottomTrailing(subView: UIView) {
        subView.translatesAutoresizingMaskIntoConstraints = false
        let t = subView.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8)
        let b = subView.bottomAnchor.constraint(equalToSystemSpacingBelow: bottomAnchor, multiplier: -8)
        NSLayoutConstraint.activate([t, b])
    }
    
//    0172 5050644
//    circulationcell@hindustantimes.com
}
