//
//  HomeView.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import SwiftUI
import MapKit

// Mock fixed charger locations
struct FixedCharger: Identifiable {
    let id = UUID()
    let name: String
    let coordinate: CLLocationCoordinate2D
    let available: Int
    let total: Int
}

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()
    @StateObject private var locationManager = LocationManager()

    @State private var cameraPosition: MapCameraPosition = .automatic
    @State private var showFixedChargerSheet = false
    @State private var selectedCharger: FixedCharger?

    // Mock charger data
    private let fixedChargers: [FixedCharger] = [
        FixedCharger(name: "EV Hub Q1",       coordinate: CLLocationCoordinate2D(latitude: 34.0540, longitude: -118.2450), available: 3, total: 6),
        FixedCharger(name: "GreenCharge Plaza",coordinate: CLLocationCoordinate2D(latitude: 34.0500, longitude: -118.2400), available: 1, total: 4),
        FixedCharger(name: "PowerStop Center", coordinate: CLLocationCoordinate2D(latitude: 34.0560, longitude: -118.2380), available: 5, total: 8),
    ]

    var body: some View {
        NavigationStack {
            VStack(spacing: 20) {

                Text("EV Buddy – Charge On Demand")
                    .font(.title2)
                    .bold()
                    .padding(.top)

                // Find Fixed Charger button
                Button(action: {
                    showFixedChargerSheet = true
                }) {
                    Text("🔍 Find Fixed Charger")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                // Find Mobile Power Driver button
                Button(action: {
                    viewModel.showDriverList = true
                }) {
                    Text("🚗 Find Mobile Power Driver")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                }

                // Map with charger pins
                Map(position: $cameraPosition) {
                    UserAnnotation()
                    ForEach(fixedChargers) { charger in
                        Annotation(charger.name, coordinate: charger.coordinate) {
                            Image(systemName: "bolt.circle.fill")
                                .font(.system(size: 28))
                                .foregroundColor(.blue)
                                .onTapGesture {
                                    selectedCharger = charger
                                }
                        }
                    }
                }
                .frame(height: 250)
                .cornerRadius(12)
                .onReceive(locationManager.$region) { newRegion in
                    cameraPosition = .region(newRegion)
                }

                Spacer()
            }
            .padding()
            // Navigate to driver list
            .navigationDestination(isPresented: $viewModel.showDriverList) {
                DriverListView(viewModel: viewModel)
            }
            // Sheet: list of fixed chargers
            .sheet(isPresented: $showFixedChargerSheet) {
                FixedChargerListView(chargers: fixedChargers)
                    .presentationDetents([.medium, .large])
            }
            // Sheet: tapped pin detail
            .sheet(item: $selectedCharger) { charger in
                ChargerDetailView(charger: charger)
                    .presentationDetents([.height(280)])
            }
        }
    }
}

// MARK: - Fixed Charger List Sheet

struct FixedChargerListView: View {
    let chargers: [FixedCharger]
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            List(chargers) { charger in
                HStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 10)
                            .fill(Color.blue.opacity(0.12))
                            .frame(width: 44, height: 44)
                        Image(systemName: "bolt.fill")
                            .font(.system(size: 18))
                            .foregroundColor(.blue)
                    }
                    VStack(alignment: .leading, spacing: 4) {
                        Text(charger.name)
                            .font(.system(size: 15, weight: .semibold))
                        Text("\(charger.available)/\(charger.total) ports available")
                            .font(.subheadline)
                            .foregroundColor(charger.available > 0 ? .green : .red)
                    }
                    Spacer()
                    Image(systemName: "chevron.right")
                        .foregroundColor(.secondary)
                        .font(.caption)
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Nearby Chargers")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("Done") { dismiss() }
                }
            }
        }
    }
}

// MARK: - Charger Detail Sheet (tap pin on map)

struct ChargerDetailView: View {
    let charger: FixedCharger
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 20) {
            // Handle
            RoundedRectangle(cornerRadius: 3)
                .fill(Color.secondary.opacity(0.3))
                .frame(width: 40, height: 5)
                .padding(.top, 10)

            Image(systemName: "bolt.circle.fill")
                .font(.system(size: 52))
                .foregroundColor(.blue)

            VStack(spacing: 6) {
                Text(charger.name)
                    .font(.title3)
                    .fontWeight(.bold)
                Text("\(charger.available) of \(charger.total) ports available")
                    .foregroundColor(charger.available > 0 ? .green : .red)
                    .fontWeight(.medium)
            }

            Button(action: { dismiss() }) {
                Text("Navigate Here")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal, 24)

            Spacer()
        }
    }
}
