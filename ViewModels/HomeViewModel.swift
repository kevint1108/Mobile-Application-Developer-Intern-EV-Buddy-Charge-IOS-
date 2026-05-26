//
//  HomeViewModel.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import Foundation

class HomeViewModel: ObservableObject {
    
    @Published var drivers: [Driver] = [
        Driver(name: "Alex Johnson", distance: "1.2 miles", eta: "5 mins", rating: 4.8),
        Driver(name: "Sarah Lee", distance: "2.5 miles", eta: "8 mins", rating: 4.6),
        Driver(name: "Michael Chen", distance: "3.1 miles", eta: "10 mins", rating: 4.9)
    ]
    
    @Published var showDriverList = false
}
