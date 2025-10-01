//
//  UIString.swift
//  MTicket

import Foundation
import UIKit
extension String {
    var isNumberExists: Bool {
        let digitsCharacters = CharacterSet(charactersIn: "0123456789")
        return CharacterSet(charactersIn: self).isSubset(of: digitsCharacters)
    }
}
