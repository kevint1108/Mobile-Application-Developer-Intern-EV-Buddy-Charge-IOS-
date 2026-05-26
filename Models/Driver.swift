//
//  Driver.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import Foundation

struct Driver: Identifiable {
    let id = UUID()
    let name: String
    let distance: String
    let eta: String
    let rating: Double
}
