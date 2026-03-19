//
//  SegmentViewDataSource.swift
//  WithInEarthUser
//
//  Created by Sierra 4 on 23/08/17.
//  Copyright © 2017 Sierra 4. All rights reserved.
//


import UIKit
import Foundation

typealias SelectedSegmentIndex = (_ index: Int) -> ()
typealias MovedToSegment = (_ controller: UIViewController,_ segment: SJSegmentTab?,_ index: Int) -> ()


class SegmentViewDataSource: NSObject {

    var segments: Array<UIViewController>?
    var containerView: UIView?
    var segmentController:SJSegmentedViewController?
    var segmentViewHeight: CGFloat = 48
    var segmentTitleFont:UIFont = UIFont.systemFont(ofSize: 14)
    var segmentTitleColor:UIColor = UIColor.black
    var selectedSegmentTitleFont:UIFont = UIFont.boldSystemFont(ofSize: 16)
    var selectedSegmentTitleColor:UIColor = UIColor.black
    var selectedSegmentBarHeight:CGFloat = 2
    var segmentShadow = SJShadow.light()
    var selectedIndex:SelectedSegmentIndex?
    var movedToSegment:MovedToSegment?
    
    
    init(segmentController: SJSegmentedViewController?, containerView: UIView?, segments: Array<UIViewController>?, segmentViewHeight: CGFloat, segmentTitleFont: UIFont, segmentTitleColor: UIColor, selectedSegmentTitleFont: UIFont, selectedSegmentTitleColor: UIColor, selectedSegmentBarHeight: CGFloat, segmentShadow: SJShadow, selectedIndex: @escaping SelectedSegmentIndex, movedToSegment: @escaping MovedToSegment) {
        
        self.segmentController = segmentController
        self.containerView = containerView
        self.segments = segments
        self.segmentViewHeight = segmentViewHeight
        self.segmentTitleFont = segmentTitleFont
        self.segmentTitleColor = segmentTitleColor
        self.selectedSegmentTitleFont = selectedSegmentTitleFont
        self.selectedSegmentTitleColor = selectedSegmentTitleColor
        self.selectedSegmentBarHeight = selectedSegmentBarHeight
        self.selectedIndex = selectedIndex
        self.movedToSegment = movedToSegment
        
        if let segmentHome = self.segmentController, let container = self.containerView, let childVCs = self.segments {
            segmentHome.segmentControllers = childVCs
            segmentHome.segmentViewHeight = self.segmentViewHeight
            segmentHome.segmentTitleFont = segmentTitleFont
            segmentHome.segmentTitleColor = UIColor.black
            segmentHome.selectedSegmentViewColor = UIColor.black
            segmentHome.selectedSegmentViewHeight = 2
            segmentHome.segmentShadow = segmentShadow//SJShadow.light()
            container.addSubview(segmentHome.view)
            segmentHome.view.frame = (container.bounds)
        }
    }
    
    
    func widthWithConstrainedWidth(_ title: String, _ width: CGFloat, font: UIFont) -> CGFloat {
        
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = title.boundingRect(with: constraintRect,
                                            options: .usesLineFragmentOrigin,
                                            attributes: [NSAttributedString.Key.font : font], context: nil)
        
        return boundingBox.width
    }
    
}


extension SegmentViewDataSource: SJSegmentedViewControllerDelegate {
    
    func didSelectSegmentAtIndex(_ index: Int) {
        print(index)
        if let block = selectedIndex {
            block(index)
        }
    }
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
        if segment != nil {
            segment?.titleColor(self.segmentTitleColor)
            segment?.titleFont(self.selectedSegmentTitleFont)
        }
        
        if let count = segmentController?.segments.count {
            if count > 0 {
                
                segment?.titleColor(self.segmentTitleColor)
                segment?.titleFont(self.selectedSegmentTitleFont)
            }
        }
        
        if let block = self.movedToSegment {
            block(controller, segment, index)
        }
        
    }
    
}



class SegmentViewDataSource2: NSObject {

    var segments: Array<UIViewController>?
    var containerView: UIView?
    var segmentController:SJSegmentedViewController?
    var segmentViewHeight: CGFloat = 48
    var segmentTitleFont:UIFont = UIFont.systemFont(ofSize: 14)
    var segmentTitleColor:UIColor = UIColor.black
    var selectedSegmentTitleFont:UIFont = UIFont.boldSystemFont(ofSize: 16)
    var selectedSegmentTitleColor:UIColor = UIColor.white
    var selectedSegmentBarHeight:CGFloat = 2
    var segmentShadow = SJShadow.light()
    var selectedIndex:SelectedSegmentIndex?
    var movedToSegment:MovedToSegment?
    
    
    init(segmentController: SJSegmentedViewController?, containerView: UIView?, segments: Array<UIViewController>?, segmentViewHeight: CGFloat, segmentTitleFont: UIFont, segmentTitleColor: UIColor, selectedSegmentTitleFont: UIFont, selectedSegmentTitleColor: UIColor, selectedSegmentBarHeight: CGFloat, segmentShadow: SJShadow,selectedSegmentViewColor:UIColor,segmentBackgroundColor:UIColor, selectedIndex: @escaping SelectedSegmentIndex, movedToSegment: @escaping MovedToSegment) {
        
        self.segmentController = segmentController
        self.containerView = containerView
        self.segments = segments
        self.segmentViewHeight = segmentViewHeight
        self.segmentTitleFont = segmentTitleFont
        self.segmentTitleColor = segmentTitleColor
        self.selectedSegmentTitleFont = selectedSegmentTitleFont
        self.selectedSegmentTitleColor = selectedSegmentTitleColor
        self.selectedSegmentBarHeight = selectedSegmentBarHeight
        self.selectedIndex = selectedIndex
        self.movedToSegment = movedToSegment
        
        if let segmentHome = self.segmentController, let container = self.containerView, let childVCs = self.segments {
            segmentHome.segmentControllers = childVCs
            segmentHome.segmentViewHeight = self.segmentViewHeight
            segmentHome.segmentTitleFont = segmentTitleFont
            segmentHome.segmentTitleColor = segmentTitleColor
            segmentHome.segmentBackgroundColor = segmentBackgroundColor
            segmentHome.selectedSegmentViewColor = selectedSegmentViewColor
            segmentHome.selectedSegmentViewHeight = 2
            segmentHome.segmentBounces = false
            segmentHome.segmentSelectedTitleColor = selectedSegmentTitleColor
            segmentHome.segmentShadow = segmentShadow//SJShadow.light()
            container.addSubview(segmentHome.view)
            segmentHome.view.frame = (container.bounds)
        }
    }
    
    
    func widthWithConstrainedWidth(_ title: String, _ width: CGFloat, font: UIFont) -> CGFloat {
        
        let constraintRect = CGSize(width: width, height: .greatestFiniteMagnitude)
        let boundingBox = title.boundingRect(with: constraintRect,
                                            options: .usesLineFragmentOrigin,
                                            attributes: [NSAttributedString.Key.font : font], context: nil)
        
        return boundingBox.width
    }
    
}


extension SegmentViewDataSource2: SJSegmentedViewControllerDelegate {
    
    func didSelectSegmentAtIndex(_ index: Int) {
        print(index)
        if let block = selectedIndex {
            block(index)
        }
    }
    
    func didMoveToPage(_ controller: UIViewController, segment: SJSegmentTab?, index: Int) {
        
  
        self.segmentController?.segments.forEachEnumerated { offset, element in
            element.titleColor(offset == index ? self.selectedSegmentTitleColor : self.segmentTitleColor)
            element.titleFont(offset == index ? self.selectedSegmentTitleFont : self.segmentTitleFont)
        }
        
        if let block = self.movedToSegment {
            block(controller, segment, index)
        }
        
    }
    
}

