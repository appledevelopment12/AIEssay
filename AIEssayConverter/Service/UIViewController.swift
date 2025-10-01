//  UIViewController.swift
//  MTicket

import Foundation
import UIKit
fileprivate var loaderView: UIView?

extension UIViewController {
    func adjustBannerHeight(_ bannerHeightConstraint: NSLayoutConstraint, extraHeight: CGFloat = 150) {
        if let superViewTop = self.view.superview?.frame.minY {
            let topSafeArea = self.view.safeAreaInsets.top
            let heightBetweenSafeAreaAndSuperview = topSafeArea - superViewTop
            bannerHeightConstraint.constant = heightBetweenSafeAreaAndSuperview + extraHeight
        }
    }
}
extension UIViewController {
    func alert(message:String,title:String = "Alert!")  {
        let alertController = UIAlertController(title: title, message: message,preferredStyle: .alert)
        let OkAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alertController.addAction(OkAction)
        self.present(alertController, animated: true, completion: nil)
    }
    func showPopup(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        self.present(alert, animated: true)
    }
    func showLoader() {
        loaderView = UIView(frame: UIScreen.main.bounds)
        loaderView?.backgroundColor = UIColor(white: 0, alpha: 0.25) // Transparent black overlay
        
        let loader = UIActivityIndicatorView(style: .large) // use .medium or .large
        loader.color = .white
        loader.center = loaderView!.center
        loader.startAnimating()
        
        loaderView?.addSubview(loader)
        view.addSubview(loaderView!)
    }
    func stopLoader() {
        DispatchQueue.main.async {
            loaderView?.removeFromSuperview()
            if let loader = self.view.subviews.first(where: { $0 is UIActivityIndicatorView }) as? UIActivityIndicatorView {
                loader.stopAnimating()
                loader.removeFromSuperview()
            }
            loaderView = nil
        }
    }
   
    func hideKeyboardWhenTappedAround() {
        let tap: UITapGestureRecognizer = UITapGestureRecognizer(target: self, action: #selector(UIViewController.dismissKeyboard))
        tap.cancelsTouchesInView = false
        view.addGestureRecognizer(tap)
    }
    @objc func dismissKeyboard() {
        view.endEditing(true)
    }
    func hexStringToUIColor(hex:String) -> UIColor {
        var cString:String = hex.trimmingCharacters(in: .whitespacesAndNewlines).uppercased()
        if (cString.hasPrefix("#")) {
            cString.remove(at: cString.startIndex)
        }
        if ((cString.count) != 6) {
            return UIColor.gray          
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
extension UITextField {
    func setInputViewDatePicker(target: Any, selector: Selector) {
        let screenWidth = UIScreen.main.bounds.width
        let datePicker = UIDatePicker(frame: CGRect(x: 0, y: 0, width: screenWidth, height: 216))
        datePicker.datePickerMode = .date
        datePicker.maximumDate = Calendar.current.date(byAdding: .year, value: -10, to: Date())
        self.inputView = datePicker
        let toolBar = UIToolbar(frame: CGRect(x: 0.0, y: 0.0, width: screenWidth, height: 44.0))
        let flexible = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let cancel = UIBarButtonItem(title: "Cancel", style: .plain, target: self, action: #selector(tapCancel))
        let doneButton = UIBarButtonItem(title: "Done", style: .plain, target: target, action: selector)
        toolBar.setItems([cancel, flexible, doneButton], animated: false)
        self.inputAccessoryView = toolBar
    }
    @objc func tapCancel() {
        self.resignFirstResponder()
    }
}
extension UIViewController {
    func showAlert(message: String) {
        let alertController = UIAlertController(title: "Alert!", message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default, handler: nil)
        alertController.addAction(okAction)
        present(alertController, animated: true, completion: nil)
    }
    func isValidEmail(email: String) -> Bool {
        let emailRegex = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$"
        let emailPredicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
    func isValidPhoneNumber(phoneNumber: String) -> Bool {
        let phoneRegex = "^\\d{10}$"
        let phoneTest = NSPredicate(format: "SELF MATCHES %@", phoneRegex)
        return phoneTest.evaluate(with: phoneNumber)
    }
    func isValidPassword(_ password: String) -> Bool {
        let passwordRegex = "^(?=.*[A-Z])(?=.*[0-9])(?=.*[a-z])(?=.*[@#$%^&+=]).{8,}$"
        let passwordPredicate = NSPredicate(format: "SELF MATCHES %@", passwordRegex)
        return passwordPredicate.evaluate(with: password)
    }
}
extension UIViewController {
    func addDoneButtonOnAllTextFields() {
        for subview in self.view.subviews {
            if let textField = subview as? UITextField {
                addDoneButtonTo(textField: textField)
            } else if let stackView = subview as? UIStackView {
                for innerSubview in stackView.arrangedSubviews {
                    if let textField = innerSubview as? UITextField {
                        addDoneButtonTo(textField: textField)
                    }
                }
            }
        }
    }
    func addDoneButtonTo(textField: UITextField) {
        let toolbar = UIToolbar()
        toolbar.sizeToFit()
        let flexibleSpace = UIBarButtonItem(barButtonSystemItem: .flexibleSpace, target: nil, action: nil)
        let doneButton = UIBarButtonItem(title: "Done", style: .done, target: self, action: #selector(doneButtonAction))
        toolbar.setItems([flexibleSpace, doneButton], animated: false)
        textField.inputAccessoryView = toolbar 
    }
    @objc func doneButtonAction() {
        self.view.endEditing(true)
    }
}
