//
//  UIView.swift
//  MTicket

import Foundation
import UIKit
class CustomCornersView: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
        applyShadow()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topLeft, .topRight, .bottomLeft],
            cornerRadii: CGSize(width: 20, height: 20)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
    private func applyShadow() {
        self.layer.shadowColor = UIColor.gray.cgColor // Gray color shadow
        self.layer.shadowOpacity = 0.2 // Set shadow opacity to 0.2
        self.layer.shadowOffset = CGSize(width: 0, height: 2) // You can adjust offset if needed
        self.layer.shadowRadius = 4 // Blur radius of the shadow
        self.layer.masksToBounds = false
    }
}
class CustomCornersVieww: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
        applyShadow()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topLeft, .topRight, .bottomLeft],
            cornerRadii: CGSize(width: 20, height: 20)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
    private func applyShadow() {
        self.layer.shadowColor = UIColor.gray.cgColor
        self.layer.shadowOpacity = 0.4
        self.layer.shadowOffset = CGSize(width: 0, height: 0)
        self.layer.shadowRadius = 4
        self.layer.masksToBounds = false
    }
}
//Top corner only
class CustomTopCornersView: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topLeft, .topRight,],
            cornerRadii: CGSize(width: 20, height: 20)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
}
//Filter bottom View click
class filterTopCornersView: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topLeft, .topRight,],
            cornerRadii: CGSize(width: 25, height: 25)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
}
// filter bottom green click
class filterTopRightCorner: UIView {
    
    private var shadowLayer: CAShapeLayer!
    
    override func layoutSubviews() {
        super.layoutSubviews()
        applyShadowAndCorners()
    }
    
    private func applyShadowAndCorners() {
        self.layoutIfNeeded()
        
        if shadowLayer != nil {
            shadowLayer.removeFromSuperlayer()
        }
        
        let cornerRadius: CGFloat = 25
        let path = UIBezierPath(
            roundedRect: bounds,
            byRoundingCorners: [.topRight],
            cornerRadii: CGSize(width: cornerRadius, height: cornerRadius)
        )
        // Create shadow layer
        shadowLayer = CAShapeLayer()
        shadowLayer.path = path.cgPath
        shadowLayer.fillColor = UIColor.white.cgColor  // Background color
        
        shadowLayer.shadowColor = UIColor.gray.cgColor
        shadowLayer.shadowPath = path.cgPath
        shadowLayer.shadowOffset = .zero
        shadowLayer.shadowOpacity = 0.4
        shadowLayer.shadowRadius = 10
        
        layer.insertSublayer(shadowLayer, at: 0)
    }
}
//Top corner only with 20 ,shadow opacity
class CustomTopCornersViews: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topLeft, .topRight,],
            cornerRadii: CGSize(width: 20, height: 20)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
}
//Bottom left & Right 15
class Custombottom15CornersView: UIView {
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.bottomLeft, .bottomRight],
            cornerRadii: CGSize(width: 15, height: 15)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
}
//custom top right and bottom right
class CustomRightTopBottomView: UIView {
    
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCustomCorners()
    }
    private func applyCustomCorners() {
        self.layoutIfNeeded()
        
        let maskPath = UIBezierPath(
            roundedRect: self.bounds,
            byRoundingCorners: [.topRight, .bottomRight],
            cornerRadii: CGSize(width: 20, height: 20)
        )
        let maskLayer = CAShapeLayer()
        maskLayer.frame = self.bounds
        maskLayer.path = maskPath.cgPath
        self.layer.mask = maskLayer
    }
}
//BOTTOM LEFT & RIGHT  CORNER
class CustomRoundedView: UIView {
    override init(frame: CGRect) {
        super.init(frame: frame)
        setupView()
    }
    required init?(coder aDecoder: NSCoder) {
        super.init(coder: aDecoder)
        setupView()
    }
    override func layoutSubviews() {
        super.layoutSubviews()
        applyCornerRadius()
    }
    private func setupView() {
        self.backgroundColor = hexStringToUIColor(hex:"E8E8E8")
    }
    private func applyCornerRadius() {
        let cornerRadii = CGSize(width: 40, height: 40)
        let path = UIBezierPath(roundedRect: self.bounds,
                                byRoundingCorners: [.bottomLeft, .bottomRight],
                                cornerRadii: cornerRadii)
        let mask = CAShapeLayer()
        mask.path = path.cgPath
        self.layer.mask = mask
    } 
    func hexStringToUIColor(hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        if ((cString.count) != 6) {
            return UIColor.gray          //EF7333
        }
        var rgbValue:UInt32 = 0
        Scanner(string: cString).scanHexInt32(&rgbValue)
        return UIColor(
            red: CGFloat((rgbValue & 0xFF0000) >> 16) / 255.0,
            green: CGFloat((rgbValue & 0x00FF00) >> 8) / 255.0,
            blue: CGFloat(rgbValue & 0x0000FF) / 255.0,
            alpha: CGFloat(1.0)
        )
    }
}
extension UIView {
    func animateClick(completion: @escaping () -> Void = {}) {
        UIView.animate(withDuration: 0.2, animations: {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
        }) { _ in
            UIView.animate(withDuration: 0.1, animations: {
                self.transform = .identity
            }) { _ in
                completion()
            }
        }
    }
}
