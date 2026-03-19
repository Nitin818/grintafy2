//
//  SwipeGesture.swift
//  Grintafy
//
//  Created by admin on 15/07/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import Foundation
import UIKit

import UIKit

//class CustomSwipeBackTransition: UIPercentDrivenInteractiveTransition {
//    var isInteractive = false
//    private weak var navigationController: UINavigationController?
//
//    init(controller: UINavigationController) {
//        self.navigationController = controller
//        super.init()
//        setupGesture(in: controller.view)
//    }
//
//    private func setupGesture(in view: UIView) {
//        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
//        panGesture.maximumNumberOfTouches = 1
//        view.addGestureRecognizer(panGesture)
//    }
//
//    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
//        guard let view = gesture.view else { return }
//
//        let translation = gesture.translation(in: view)
//        let velocity = gesture.velocity(in: view)
//
//        let isRTL = L102Language.isRTL
//
//        // Direction setup
//        let swipeDistance = isRTL ? -translation.x : translation.x
//        let swipeVelocity = isRTL ? -velocity.x : velocity.x
//        let progress = max(min(swipeDistance / view.bounds.width, 1), 0)
//
//        switch gesture.state {
//        case .began:
//            let correctSwipe = isRTL ? velocity.x < 0 : velocity.x > 0
//            if correctSwipe {
//                isInteractive = true
//                navigationController?.popViewController(animated: true)
//            }
//
//        case .changed:
//            guard isInteractive else { return }
//            update(progress)
//
//        case .ended, .cancelled:
//            guard isInteractive else { return }
//            isInteractive = false
//
//            if progress > 0.3 || abs(swipeVelocity) > 1000 {
//                finish()
//            } else {
//                cancel()
//            }
//
//        default:
//            break
//        }
//    }
//
//}
protocol DisableCustomSwipeBack {}

class CustomSwipeBackTransition: UIPercentDrivenInteractiveTransition, UIGestureRecognizerDelegate {
    var isInteractive = false
    private weak var navigationController: UINavigationController?

    init(controller: UINavigationController) {
        self.navigationController = controller
        super.init()
        setupGesture(in: controller.view)
    }

    private func setupGesture(in view: UIView) {
        let panGesture = UIPanGestureRecognizer(target: self, action: #selector(handlePan(_:)))
        panGesture.maximumNumberOfTouches = 1
        panGesture.delegate = self // ✅ Set delegate
        view.addGestureRecognizer(panGesture)
    }

    // ✅ Allow multiple gestures together
    func gestureRecognizer(_ gestureRecognizer: UIGestureRecognizer, shouldRecognizeSimultaneouslyWith otherGestureRecognizer: UIGestureRecognizer) -> Bool {
        return true
    }
    
    // ✅ Optional: prevent conflict when in certain states
    func gestureRecognizerShouldBegin(_ gestureRecognizer: UIGestureRecognizer) -> Bool {
        guard let nav = navigationController else { return true }
        return nav.viewControllers.count > 1
    }
    
    @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard let view = gesture.view,
              let topVC = navigationController?.topViewController else { return }

        if topVC is DisableCustomSwipeBack { return }

        let location = gesture.location(in: view)
        let translation = gesture.translation(in: view)
        let velocity = gesture.velocity(in: view)

        let isRTL = L102Language.isRTL
        let swipeDistance = isRTL ? -translation.x : translation.x
        let swipeVelocity = isRTL ? -velocity.x : velocity.x
        let progress = max(min(swipeDistance / view.bounds.width, 1), 0)

        let edgeThreshold: CGFloat = 50.0 // ⬅️ swipe must start within this distance from edge
        let isValidEdgeStart = isRTL ? (location.x >= view.bounds.width - edgeThreshold) :
                                       (location.x <= edgeThreshold)

        switch gesture.state {
        case .began:
            let correctSwipe = isRTL ? velocity.x < 0 : velocity.x > 0
            if correctSwipe && isValidEdgeStart {
                isInteractive = true
                navigationController?.popViewController(animated: true)
            }

        case .changed:
            guard isInteractive else { return }
            update(progress)

        case .ended, .cancelled:
            guard isInteractive else { return }
            isInteractive = false

            if progress > 0.3 || abs(swipeVelocity) > 1000 {
                finish()
            } else {
                cancel()
            }

        default:
            break
        }
    }

  /*  @objc private func handlePan(_ gesture: UIPanGestureRecognizer) {
        guard let view = gesture.view,
              let topVC = navigationController?.topViewController else { return }

        if topVC is DisableCustomSwipeBack { return }

        let translation = gesture.translation(in: view)
        let velocity = gesture.velocity(in: view)

        let isRTL = L102Language.isRTL
        let swipeDistance = isRTL ? -translation.x : translation.x
        let swipeVelocity = isRTL ? -velocity.x : velocity.x
        let progress = max(min(swipeDistance / view.bounds.width, 1), 0)

        switch gesture.state {
        case .began:
            let correctSwipe = isRTL ? velocity.x < 0 : velocity.x > 0
            if correctSwipe {
                isInteractive = true
                navigationController?.popViewController(animated: true)
            }

        case .changed:
            guard isInteractive else { return }
            update(progress)

        case .ended, .cancelled:
            guard isInteractive else { return }
            isInteractive = false

            if progress > 0.3 || abs(swipeVelocity) > 1000 {
                finish()
            } else {
                cancel()
            }

        default:
            break
        }
    }*/
}


class CustomNavAnimator: NSObject, UIViewControllerAnimatedTransitioning {
    
    let isPop: Bool

    init(isPop: Bool) {
        self.isPop = isPop
        super.init()
    }

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return 0.3
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        let container = context.containerView
        guard let fromVC = context.viewController(forKey: .from),
              let toVC = context.viewController(forKey: .to),
              let fromView = fromVC.view,
              let toView = toVC.view else {
            context.completeTransition(false)
            return
        }

        let isRTL = L102Language.isRTL
        let directionMultiplier: CGFloat = isRTL ? -1 : 1
        let screenWidth = container.bounds.width

        let offset = directionMultiplier * screenWidth
        let reducedOffset = directionMultiplier * screenWidth * 0.3

        if isPop {
            container.insertSubview(toView, belowSubview: fromView)
            toView.frame = container.bounds.offsetBy(dx: -reducedOffset, dy: 0)
        } else {
            container.addSubview(toView)
            toView.frame = container.bounds.offsetBy(dx: offset, dy: 0)
        }

        let duration = transitionDuration(using: context)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut) {
            if self.isPop {
                fromView.frame = fromView.frame.offsetBy(dx: offset, dy: 0)
                toView.frame = container.bounds
            } else {
                toView.frame = container.bounds
                fromView.frame = fromView.frame.offsetBy(dx: -reducedOffset, dy: 0)
            }
        } completion: { finished in
            context.completeTransition(!context.transitionWasCancelled)
        }
    }
}

/*class CustomNavAnimator: NSObject, UIViewControllerAnimatedTransitioning {

    let isPop: Bool

    init(isPop: Bool) {
        self.isPop = isPop
        super.init()
    }

    func transitionDuration(using transitionContext: UIViewControllerContextTransitioning?) -> TimeInterval {
        return 0.3
    }

    func animateTransition(using context: UIViewControllerContextTransitioning) {
        let container = context.containerView

        guard let fromVC = context.viewController(forKey: .from),
              let toVC = context.viewController(forKey: .to) else {
            context.completeTransition(false)
            return
        }

        let screenWidth = container.bounds.width
        let toView = toVC.view!
        let fromView = fromVC.view!

        if isPop {
            container.insertSubview(toView, belowSubview: fromView)
            toView.frame = container.bounds.offsetBy(dx: -screenWidth * 0.3, dy: 0)
        } else {
            container.addSubview(toView)
            toView.frame = container.bounds.offsetBy(dx: screenWidth, dy: 0)
        }

        let duration = transitionDuration(using: context)

        UIView.animate(withDuration: duration, delay: 0, options: .curveEaseOut) {
            if self.isPop {
                fromView.frame = fromView.frame.offsetBy(dx: screenWidth, dy: 0)
                toView.frame = container.bounds
            } else {
                toView.frame = container.bounds
                fromView.frame = fromView.frame.offsetBy(dx: -screenWidth * 0.3, dy: 0)
            }
        } completion: { finished in
            context.completeTransition(!context.transitionWasCancelled)
        }
    }
}*/


class NavigationDelegateHandler: NSObject, UINavigationControllerDelegate {

    var interactionController: CustomSwipeBackTransition?

    func navigationController(_ navigationController: UINavigationController,
                              animationControllerFor operation: UINavigationController.Operation,
                              from fromVC: UIViewController,
                              to toVC: UIViewController) -> UIViewControllerAnimatedTransitioning? {
        return CustomNavAnimator(isPop: operation == .pop)
    }

    func navigationController(_ navigationController: UINavigationController,
                              interactionControllerFor animationController: UIViewControllerAnimatedTransitioning)
    -> UIViewControllerInteractiveTransitioning? {
        return interactionController?.isInteractive == true ? interactionController : nil
    }
}


