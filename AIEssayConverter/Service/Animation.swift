//
//  Animation.swift
//  MTickets

import Foundation
import UIKit
class ViewAnimator {
    static let shared = ViewAnimator()
    /// Animate views with spring effect from top
     func animateFromTop(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(translationX: 0, y: -container.frame.height)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
       /// Animate views with spring effect and scaleX(small to biggest)
     func animateScaleX(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(scaleX: 0.1, y: 0.1)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
     /// Animate views with spring effect from Bottom
     func animateFromBottom(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(translationX: 0, y: container.frame.height)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
    /// Animate views with Expand Horizantly from middle of screen
     func animateExpandHorizantly(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(scaleX: 0.1, y: 1)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
    func animateMiddle(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(scaleX: 0.1, y: 1)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
    //// Animate from top
    func animateTop(_ views: [UIView], in container: UIView, duration: TimeInterval = 1.0, damping: CGFloat = 0.9, velocity: CGFloat = 1.0) {
        for view in views {
            view.transform = CGAffineTransform(scaleX: 0.1, y: 1)
        }
        UIView.animate(withDuration: duration, delay: 0, usingSpringWithDamping: damping, initialSpringVelocity: velocity, options: .curveEaseOut, animations: {
            for view in views {
                view.transform = .identity
            }
        }, completion: nil)
    }
}
