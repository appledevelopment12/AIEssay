//
//  UICollectionView.swift
//  MTicket
import Foundation
import UIKit
extension UICollectionViewCell {
 
    func animateClick(view: UIView, completion: @escaping () -> Void) {
        UIView.animate(withDuration: 0.2, animations: {
            view.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1, animations: {
                view.transform = .identity
            }) { _ in
                completion()
            }
        }
    }
}
