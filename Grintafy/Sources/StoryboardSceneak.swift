//
//  StoryboardScene.swift
//  StreamLabsAssignment
//
//  Created by Jude on 16/02/2019.
//  Copyright © 2019 streamlabs. All rights reserved.
//

import Foundation
import UIKit

protocol StoryboardSceneak: class {
    static var sceneStoryboard: UIStoryboard { get }
    static var sceneIdentifier: String { get }
}

extension StoryboardSceneak {
    static var sceneIdentifier: String {
        return String(describing: self)
    }
}

extension StoryboardSceneak where Self: UIViewController {
//    static func instantiate() -> Self {
//        let storyboard = Self.sceneStoryboard
//        let viewController = storyboard.instantiateViewController(withIdentifier: self.sceneIdentifier)
//        guard let conformingViewController = viewController as? Self else {
//            fatalError("View Controller Is Not Of Type or Class '\(self)'.")
//        }
//        return conformingViewController
//    }
}
