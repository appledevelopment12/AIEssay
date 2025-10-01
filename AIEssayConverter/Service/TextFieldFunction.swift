//
//  TextFieldFunction.swift
//  MTickets

import UIKit
extension UITextField: UITextFieldDelegate {

}
extension UITextField {
    public func textField(_ textField: UITextField, shouldChangeCharactersIn range: NSRange, replacementString string: String) -> Bool {
        let allowedCharacters = CharacterSet.decimalDigits
        return string.rangeOfCharacter(from: allowedCharacters.inverted) == nil
    }
}
import UIKit

extension UITextField {
    func formatCardNumber(range: NSRange, replacementString string: String) -> Bool {
        let digitSet = CharacterSet.decimalDigits
        if string.rangeOfCharacter(from: digitSet.inverted) != nil {
            return false
        }
        guard let currentText = self.text else { return true }
        let newString = (currentText as NSString).replacingCharacters(in: range, with: string)
        let trimmedString = newString.replacingOccurrences(of: " ", with: "")
        if trimmedString.count > 16 {
            return false
        }
        var formattedString = ""
        for (index, character) in trimmedString.enumerated() {
            if index % 4 == 0 && index > 0 {
                formattedString += " "
            }
            formattedString.append(character)
        }
        self.text = formattedString
        return false
    }
    func validateCVV(range: NSRange, replacementString string: String) -> Bool {
        guard let currentText = self.text else { return true }
        let newString = (currentText as NSString).replacingCharacters(in: range, with: string)
        let isNumeric = CharacterSet.decimalDigits.isSuperset(of: CharacterSet(charactersIn: string))
        return newString.count <= 4 && isNumeric
    }
    func expiryDate(range: NSRange, replacementString string: String) -> Bool {
        let allowedCharacters = CharacterSet.decimalDigits
        if string.rangeOfCharacter(from: allowedCharacters.inverted) != nil {
            return false
        }
        guard let text = self.text else { return true }
        let newString = (text as NSString).replacingCharacters(in: range, with: string)
        let trimmedString = newString.replacingOccurrences(of: "/", with: "")
        if trimmedString.count > 4 {
            return false
        }
        if trimmedString.count >= 2 {
            let month = String(trimmedString.prefix(2))
            if let monthInt = Int(month), monthInt < 1 || monthInt > 12 {
                return false
            }
            let year = String(trimmedString.suffix(trimmedString.count - 2))
            self.text = month + (year.isEmpty ? "" : "/") + year
        } else {
            self.text = trimmedString
        }
        return false
    }
}
extension UIViewController {
    func isAllowedInput(_ textField: UITextField, string: String, maxLength: Int, allowedCharacters: String, range: NSRange) -> Bool {
        let allowedCharacterSet = CharacterSet(charactersIn: allowedCharacters)
        let typedCharacterSet = CharacterSet(charactersIn: string)
        guard allowedCharacterSet.isSuperset(of: typedCharacterSet) else { return false }
        
        let currentText = textField.text ?? ""
        let newLength = (currentText as NSString).replacingCharacters(in: range, with: string).count
        return newLength <= maxLength
    }
}
