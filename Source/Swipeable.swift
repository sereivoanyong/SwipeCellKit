//
//  Swipeable.swift
//
//  Created by Jeremy Koch
//  Copyright © 2017 Jeremy Koch. All rights reserved.
//

import UIKit

// MARK: - Internal 

@MainActor protocol Swipeable: AnyObject {
    var state: SwipeState { get set }
    
    var actionsContainerView: UIView { get }
    
    var actionsView: SwipeActionsView? { get set }
    
    var frame: CGRect { get }
    
    var scrollView: UIScrollView? { get }
    
    var indexPath: IndexPath? { get }
    
    var panGestureRecognizer: UIGestureRecognizer { get }
}

extension SwipeTableViewCell: Swipeable {
    var actionsContainerView: UIView {
        return self
    }
}
extension SwipeCollectionViewCell: Swipeable {
    var actionsContainerView: UIView {
        return contentView
    }
}

enum SwipeState: Int {
    case center = 0
    case left
    case right
    case dragging
    case animatingToCenter
    
    init(orientation: SwipeActionsOrientation) {
        self = orientation == .left ? .left : .right
    }
    
    var isActive: Bool { return self != .center }
}
