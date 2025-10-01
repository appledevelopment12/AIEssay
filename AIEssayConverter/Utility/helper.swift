//
//  helper.swift
//  AIEssayConverter
//
//  Created by Rohit on 22/08/25.
//

import Foundation
func formattedDate() -> String {
    let formatter = DateFormatter()
    formatter.dateFormat = "h:mm a, dd/MM/yyyy"  // 4:30 PM, 21/05/2025
    return formatter.string(from: Date())
}
