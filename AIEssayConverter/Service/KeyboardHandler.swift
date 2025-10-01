//
//  KeyboardHandler.swift
//  MTickets

import Foundation
import UIKit
//class KeyboardHandler {
//    private weak var scrollView: UIScrollView?
//    private weak var viewController: UIViewController?
//    private weak var activeField: UIView?
//    init(scrollView: UIScrollView, viewController: UIViewController, activeField: UIView?) {
//        self.scrollView = scrollView
//        self.viewController = viewController
//        self.activeField = activeField
//        registerForKeyboardNotifications()
//    }
//    deinit {
//        NotificationCenter.default.removeObserver(self)
//    }
//    private func registerForKeyboardNotifications() {
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillShow), name: NSNotification.Name.UIResponder.keyboardWillShowNotification, object: nil)
//        NotificationCenter.default.addObserver(self, selector: #selector(keyboardWillHide), name: NSNotification.Name.UIKeyboardWillHide, object: nil)
//    }
//    @objc private func keyboardWillShow(notification: Notification) {
//        guard let scrollView = scrollView else { return }
//        if let keyboardSize = (notification.userInfo?[UIResponder.keyboardFrameEndUserInfoKey] as? NSValue)?.cgRectValue {
//            let contentInsets = UIEdgeInsets(top: 0, left: 0, bottom: keyboardSize.height, right: 0)
//            scrollView.contentInset = contentInsets
//            scrollView.scrollIndicatorInsets = contentInsets
//            
//            if let activeField = activeField {
//                let rect = activeField.convert(activeField.bounds, to: scrollView)
//                scrollView.scrollRectToVisible(rect, animated: true)
//            }
//        }
//    }
//    @objc private func keyboardWillHide(notification: Notification) {
//        guard let scrollView = scrollView else { return }
//        scrollView.contentInset = .zero
//        scrollView.scrollIndicatorInsets = .zero
//    }
//}
