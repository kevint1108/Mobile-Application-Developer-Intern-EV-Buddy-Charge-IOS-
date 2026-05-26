//
//  DriverListView.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import SwiftUI

struct DriverListView: View {
    
    @ObservedObject var viewModel: HomeViewModel
    
    var body: some View {
        List(viewModel.drivers) { driver in
            VStack(alignment: .leading, spacing: 6) {
                Text(driver.name)
                    .font(.headline)
                Text("Distance: \(driver.distance)")
                Text("ETA: \(driver.eta)")
                Text("Rating: ⭐️ \(String(format: "%.1f", driver.rating))")
            }
            .padding(.vertical, 5)
        }
        .navigationTitle("Nearby Drivers")
    }
}
