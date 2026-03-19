//
//  PredictionMatchSelectClubVC.swift
//  Grintafy
//
//  Created by admin on 15/09/25.
//  Copyright © 2025 com.example. All rights reserved.
//

import UIKit

class PredictionMatchSelectClubVC: UIViewController {
    
    @IBOutlet weak var viewBG: UIView!
    @IBOutlet weak var viewMain: UIView!
    @IBOutlet weak var favClubCV: UICollectionView!
    @IBOutlet weak var favClubPageControl: UIPageControl!
    @IBOutlet weak var lblHeaderTitle: UILabel!
    @IBOutlet weak var lblClubNameTitle: UILabel!
    
    let favClubCellIdentifier = "FavClubPredictionCVCell"
    var teams = [Team1]()
    var selectedTeamId = ""
    var selectedStandingTeamId = ""
    var selectedTeamImage = ""
    var clouserUpdateClubImage :((String,String)->())?
    var openWith = ""
    var clouserBack:(()->())?
    var selectedLeagueId : String?
    private var didInitialCentering = false
    
    override func viewDidLoad() {
        super.viewDidLoad()
        selectedTeamId = teams.first?.id ?? ""
        selectedStandingTeamId = teams.first?.id ?? ""
        selectedTeamImage = teams.first?.image ?? ""
        lblClubNameTitle?.text = teams.first?.name ?? ""
     //   lblHeaderTitle?.text = "Choose your\nfavorite club?".localized
        lblHeaderTitle?.font = UIFont(name: "CircularStd-Bold", size: 23)
        lblClubNameTitle?.font = UIFont(name: "CircularStd-Regular", size: 20)
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3, execute: {[self] in
            viewBG.backgroundColor = UIColor.black.withAlphaComponent(0.75)
        })
        
        let layout = CenterZoomFlowLayout()
        layout.itemSize = CGSize(width: 140, height: 140) // base size of side cards
        layout.minimumLineSpacing = 20
        favClubCV.collectionViewLayout = layout
        favClubCV.register(
            UINib(nibName: "FavClubPredictionCVCell", bundle: nil),
            forCellWithReuseIdentifier: favClubCellIdentifier
        )
        
        DispatchQueue.main.asyncAfter(deadline: .now()) { [self] in
            favClubPageControl.numberOfPages = teams.count
            favClubPageControl.currentPage = 0
        }
        
        
        favClubCV.dataSource = self
        favClubCV.delegate = self
        
        favClubCV.decelerationRate = .fast
        favClubCV.showsHorizontalScrollIndicator = false
        favClubCV.clipsToBounds = false    // allow scaled cell to be visible
        let inset = (favClubCV.bounds.width - layout.itemSize.width) / 2
        favClubCV.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        
            viewBG.addTapGesture { tap in
                if self.openWith != "first"{
                    self.dismiss(animated: true)
                }else{
                    self.clouserBack?()
                    self.dismiss(animated: false)
                }
            }
        
        
//        viewMain.addTapGesture { tap in
//            self.dismiss(animated: true)
//        }
        
    }
    
//    override func viewDidLayoutSubviews() {
//        super.viewDidLayoutSubviews()
//        
//        // Center first/last item by adding side insets
//        if let layout = favClubCV.collectionViewLayout as? UICollectionViewFlowLayout {
//            let inset = (favClubCV.bounds.width - layout.itemSize.width) / 2
//            favClubCV.contentInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
//            favClubCV.contentOffset = CGPoint(x: -favClubCV.contentInset.left, y: 0)
//        }
//    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        UIView.performWithoutAnimation {
            favClubCV.collectionViewLayout.invalidateLayout()
            favClubCV.layoutIfNeeded()
        }
        
        guard !didInitialCentering else { return }
        didInitialCentering = true
        
        let indexPath = IndexPath(item: 0, section: 0)
        
        if L102Language.isRTL{
            favClubCV.semanticContentAttribute = .forceRightToLeft
           //favClubCV.transform = CGAffineTransform(scaleX: -1, y: 1)
           // favClubPageControl.transform = CGAffineTransform(scaleX: -1, y: 1)
            favClubPageControl.semanticContentAttribute = .forceRightToLeft
        }
        
        favClubCV.scrollToItem(
            at: indexPath,
            at: .centeredHorizontally,
            animated: false
        )
        
    }
    
    func setTeamApi(isLoader:Bool=true) {
        APIManager.shared.request(with: ClubEndPoint.clubSetTeam(id: selectedTeamId, leagueId: selectedLeagueId), completion: { [weak self] (response) in
            guard let weakSelf = self else {return}
            switch response {
            case .success(_):
                self?.clouserUpdateClubImage?(self?.selectedTeamImage ?? "",self?.selectedStandingTeamId ?? "")
                self?.dismiss(animated: true)
            case.failure(let str, _):
                Alerts.shared.show(alert: Alert.oops.getLocalised(), message: ^str, type: .info)
            }

        
        }, loader: isLoader)
    }
    
    
    @IBAction func chooseClicked(_ sender: UIButton) {
        viewBG.backgroundColor = UIColor.clear
        if selectedTeamId != ""{
            setTeamApi()
        }
    }
    
}

extension PredictionMatchSelectClubVC: UICollectionViewDataSource, UICollectionViewDelegate {
    func collectionView(_ collectionView: UICollectionView,
                        numberOfItemsInSection section: Int) -> Int {
        teams.count
    }
    
    func collectionView(_ collectionView: UICollectionView,
                        cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        guard let cell = collectionView.dequeueReusableCell(
            withReuseIdentifier: favClubCellIdentifier,
            for: indexPath
        ) as? FavClubPredictionCVCell else {
            fatalError("Could not dequeue FavClubPredictionCVCell")
        }
        cell.teams = teams[indexPath.item]
        // cell.selectionStyle = .none
        
        if L102Language.isRTL{
        //    cell.contentView.transform = CGAffineTransform(scaleX: -1, y: 1)
        }
        
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        // center tapped item
        // collectionView.scrollToItem(at: indexPath, at: .centeredHorizontally, animated: true)
    }
    

    func scrollViewDidEndDecelerating(_ scrollView: UIScrollView) {
        updateCurrentPage()
    }

    func scrollViewDidEndDragging(_ scrollView: UIScrollView, willDecelerate decelerate: Bool) {
        if !decelerate { updateCurrentPage() }
    }

    private func updateCurrentPage() {
        let center = favClubCV.bounds.size.width / 2 + favClubCV.contentOffset.x
        if let indexPath = favClubCV.indexPathForItem(at: CGPoint(x: center,
                                                                       y: favClubCV.bounds.midY)) {
            favClubPageControl.currentPage = indexPath.item
            selectedTeamId = teams[indexPath.item].id ?? ""
            selectedTeamImage = teams[indexPath.item].image ?? ""
            selectedStandingTeamId = teams[indexPath.item].id ?? ""
            lblClubNameTitle?.text = teams[indexPath.item].name ?? ""
        }
    }
}


final class CenterZoomFlowLayout: UICollectionViewFlowLayout {

    private let activeDistance: CGFloat = 200     // distance where zoom effect is active
    private let zoomFactor: CGFloat = 0.5       // 30% bigger at center
    private let minAlpha: CGFloat = 0.4           // fade side cells

    override func prepare() {
        super.prepare()
        guard let cv = collectionView else { return }
        
        let inset = (cv.bounds.width - itemSize.width) / 2
        sectionInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        scrollDirection = .horizontal             // ✅ must be horizontal
        minimumLineSpacing = 20
    }

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        return true                                // recalc on scroll
    }

    override func layoutAttributesForElements(in rect: CGRect)
    -> [UICollectionViewLayoutAttributes]? {
        guard let cv = collectionView,
              let attributes = super.layoutAttributesForElements(in: rect) else { return nil }

        let centerX = cv.contentOffset.x + cv.bounds.width / 2
        let visibleRect = CGRect(origin: cv.contentOffset, size: cv.bounds.size)

        // copy attributes so we can mutate them
        let updated = attributes.map { $0.copy() as! UICollectionViewLayoutAttributes }

        for attr in updated where visibleRect.intersects(attr.frame) {
            let distance = abs(attr.center.x - centerX)
            let ratio = max(0, 1 - distance / activeDistance)       // 1 at center
            let scale = 1 + zoomFactor * ratio                      // grow
            attr.transform = CGAffineTransform(scaleX: scale, y: scale)
            attr.alpha = minAlpha + (1 - minAlpha) * ratio          // fade
            attr.zIndex = Int(scale * 10)
        }
        return updated
    }

    // snap to nearest cell
    override func targetContentOffset(forProposedContentOffset proposedContentOffset: CGPoint,
                                      withScrollingVelocity velocity: CGPoint) -> CGPoint {
        guard let cv = collectionView else { return proposedContentOffset }

        let proposedCenterX = proposedContentOffset.x + cv.bounds.width / 2
        let targetRect = CGRect(x: proposedContentOffset.x,
                                y: 0,
                                width: cv.bounds.width,
                                height: cv.bounds.height)

        guard let attributes = super.layoutAttributesForElements(in: targetRect) else {
            return proposedContentOffset
        }

        var closest = attributes.first!
        for attr in attributes where abs(attr.center.x - proposedCenterX)
                                    < abs(closest.center.x - proposedCenterX) {
            closest = attr
        }
        let newOffsetX = closest.center.x - cv.bounds.width / 2
        return CGPoint(x: newOffsetX, y: proposedContentOffset.y)
    }
}

final class LiftCenterFlowLayout: UICollectionViewFlowLayout {

    // tuning
    public var liftOffset: CGFloat = 18      // how much the center item lifts up (pts)
    public var centerScale: CGFloat = 1.12   // scale for the center item
    public var sideScale: CGFloat = 0.95     // scale for side items (subtle)
    // active radius for influence (smaller → only very near item is affected)
    // We'll compute it from itemSize + spacing in layoutAttributesForElements

    override func prepare() {
        super.prepare()
        scrollDirection = .horizontal
        // default values if not set by controller
        if itemSize == .zero {
            itemSize = CGSize(width: 72, height: 72)
        }
        if minimumLineSpacing == 0 {
            minimumLineSpacing = 12
        }
    }

    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        // MUST return true so the attributes are recalculated while scrolling
        return true
    }

    override func layoutAttributesForElements(in rect: CGRect)
    -> [UICollectionViewLayoutAttributes]? {

        guard let cv = collectionView,
              let superAttrs = super.layoutAttributesForElements(in: rect) else {
            return nil
        }

        // copy attributes to avoid mutating cached ones
        let attributes = superAttrs.map { $0.copy() as! UICollectionViewLayoutAttributes }

        // center x of the collection view's visible area
        let centerX = cv.contentOffset.x + cv.bounds.width / 2

        // compute a sensible maxDistance so only very nearby items are influenced
        // smaller value means only the closest item will get near 1.0 ratio
        let maxDistance = (itemSize.width + minimumLineSpacing) * 0.6

        for attr in attributes {
            // reset transform first (avoid accumulating transforms)
            attr.transform = CGAffineTransform.identity

            // distance from center
            let distance = abs(attr.center.x - centerX)

            // ratio: 1.0 when item at centerX; 0.0 when distance >= maxDistance
            let ratio = max(0, 1 - (distance / maxDistance))

            if ratio > 0 {
                // scale between sideScale -> centerScale using ratio
                let scale = sideScale + (centerScale - sideScale) * ratio
                // start with identity then scale then translate up
                var t = CGAffineTransform.identity
                t = t.scaledBy(x: scale, y: scale)

                // lift up proportionally to ratio
                let lift = liftOffset * ratio
                t = t.translatedBy(x: 0, y: -lift)

                attr.transform = t
                attr.zIndex = Int(ratio * 1000) // highest z for very center
            } else {
                // keep default small scaling for side items
                attr.transform = CGAffineTransform(scaleX: sideScale, y: sideScale)
                attr.zIndex = 0
            }
        }

        return attributes
    }

    // center snapping (optional/keeps center aligned)
    override func targetContentOffset(forProposedContentOffset proposedContentOffset: CGPoint,
                                      withScrollingVelocity velocity: CGPoint) -> CGPoint {
        guard let cv = collectionView else { return proposedContentOffset }

        let proposedCenterX = proposedContentOffset.x + cv.bounds.width / 2
        let targetRect = CGRect(x: proposedContentOffset.x,
                                y: 0,
                                width: cv.bounds.width,
                                height: cv.bounds.height)

        guard let attrs = super.layoutAttributesForElements(in: targetRect) else {
            return proposedContentOffset
        }

        // pick closest
        let closest = attrs.min(by: { abs($0.center.x - proposedCenterX) < abs($1.center.x - proposedCenterX) })!
        let newOffsetX = closest.center.x - cv.bounds.width / 2
        return CGPoint(x: newOffsetX, y: proposedContentOffset.y)
    }
}


class BottomCenterZoomFlowLayout: UICollectionViewFlowLayout {
    
    private let normalSize = CGSize(width: 50, height: 60)
    private let selectedSize = CGSize(width: 58, height: 76)
    
    override func prepare() {
        super.prepare()
        guard let cv = collectionView else { return }
        
        let inset = (cv.bounds.width - itemSize.width) / 2
        sectionInset = UIEdgeInsets(top: 0, left: inset, bottom: 0, right: inset)
        scrollDirection = .horizontal
        itemSize = normalSize
        minimumLineSpacing = 16
    }
    
    override func shouldInvalidateLayout(forBoundsChange newBounds: CGRect) -> Bool {
        return true
    }
    
    var currentCenteredIndexPath: IndexPath?

    override func layoutAttributesForElements(in rect: CGRect) -> [UICollectionViewLayoutAttributes]? {
        guard let cv = collectionView,
              let attributes = super.layoutAttributesForElements(in: rect)?
            .map({ $0.copy() as! UICollectionViewLayoutAttributes }) else { return nil }
        
        let centerX = cv.contentOffset.x + cv.bounds.width / 2
        var closestAttr: UICollectionViewLayoutAttributes?
        var smallestDistance: CGFloat = .greatestFiniteMagnitude
        
        for attr in attributes {
            let distance = abs(attr.center.x - centerX)
            
            if distance < smallestDistance {
                smallestDistance = distance
                closestAttr = attr
            }
            
            // Zoom + shift
            let maxDistance = (itemSize.width + minimumLineSpacing)
            let ratio = max(0, 1 - (distance / maxDistance))
            let width = itemSize.width + (itemSize.width * 0.2 * ratio) // 20% scale
            let height = itemSize.height + (itemSize.height * 0.2 * ratio)
            
            let scaleX = width / itemSize.width
            let scaleY = height / itemSize.height
            let maxShift: CGFloat = 10
            let shift = maxShift * ratio
            
            attr.transform = CGAffineTransform.identity
                .translatedBy(x: 0, y: shift)
                .scaledBy(x: scaleX, y: scaleY)
            attr.zIndex = Int(1000 * ratio)
        }
        
        // Update current center
        currentCenteredIndexPath = closestAttr?.indexPath
        
        return attributes
    }



    override func targetContentOffset(
        forProposedContentOffset proposedContentOffset: CGPoint,
        withScrollingVelocity velocity: CGPoint) -> CGPoint {

        guard let cv = collectionView else { return proposedContentOffset }

        let centerX = proposedContentOffset.x + cv.bounds.width / 2
        let rect = CGRect(x: proposedContentOffset.x, y: 0,
                          width: cv.bounds.width, height: cv.bounds.height)

        guard let attributes = super.layoutAttributesForElements(in: rect) else {
            return proposedContentOffset
        }

        let closest = attributes.min(by: {
            abs($0.center.x - centerX) < abs($1.center.x - centerX)
        })!

        return CGPoint(x: closest.center.x - cv.bounds.width / 2,
                       y: proposedContentOffset.y)
    }
}

extension UICollectionView {
    func centeredIndexPath() -> IndexPath? {
        let point = CGPoint(x: bounds.midX + contentOffset.x,
                            y: bounds.midY + contentOffset.y)
        return indexPathForItem(at: point)
    }
}

extension Notification.Name {
    static let centerCellChanged = Notification.Name("centerCellChanged")
}
