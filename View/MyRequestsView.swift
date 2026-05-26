//
//  MyRequestsView.swift
//  EVBuddy
//
//  Created by Kevin Tang on 2/24/26.
//

import SwiftUI

// MARK: - Model

enum RequestStatus: String {
    case completed  = "Completed"
    case inProgress = "In Progress"
    case cancelled  = "Cancelled"
}

enum RequestType {
    case mobileDriver
    case fixedCharger
}

struct ChargingRequest: Identifiable {
    let id = UUID()
    let type: RequestType
    let title: String
    let subtitle: String
    let date: String
    let kWh: Int
    let status: RequestStatus
}

// MARK: - View

struct MyRequestsView: View {

    private let requests: [ChargingRequest] = [
        ChargingRequest(type: .mobileDriver, title: "Mobile Driver",  subtitle: "Driver: Alex Johnson", date: "Feb 22, 2026", kWh: 18, status: .completed),
        ChargingRequest(type: .fixedCharger, title: "Fixed Charger",  subtitle: "Station: EV Hub Q1",   date: "Feb 18, 2026", kWh: 30, status: .completed),
        ChargingRequest(type: .mobileDriver, title: "Mobile Driver",  subtitle: "Driver: Sarah Lee",    date: "Feb 14, 2026", kWh: 0,  status: .cancelled),
        ChargingRequest(type: .fixedCharger, title: "Fixed Charger",  subtitle: "Station: GreenCharge", date: "Feb 10, 2026", kWh: 25, status: .completed),
        ChargingRequest(type: .mobileDriver, title: "Mobile Driver",  subtitle: "Driver: Michael Chen", date: "Feb 5, 2026",  kWh: 12, status: .inProgress),
    ]

    var body: some View {
        NavigationStack {
            List {
                // Stats summary section
                Section {
                    statsRow
                }
                .listRowBackground(Color(.systemGroupedBackground))
                .listRowInsets(EdgeInsets())

                // Requests list
                Section(header: Text("Recent Sessions")) {
                    ForEach(requests) { request in
                        RequestRowView(request: request)
                    }
                }
            }
            .listStyle(.insetGrouped)
            .navigationTitle("My Requests")
        }
    }

    // MARK: - Stats Row

    private var statsRow: some View {
        HStack(spacing: 0) {
            statCell(
                value: "\(requests.filter { $0.status == .completed }.count)",
                label: "Completed",
                color: .green
            )
            Divider().frame(height: 40)
            statCell(
                value: "\(requests.reduce(0) { $0 + $1.kWh }) kWh",
                label: "Total Charged",
                color: .blue
            )
            Divider().frame(height: 40)
            statCell(
                value: "\(requests.filter { $0.status == .cancelled }.count)",
                label: "Cancelled",
                color: .red
            )
        }
        .padding(.vertical, 12)
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
    }

    private func statCell(value: String, label: String, color: Color) -> some View {
        VStack(spacing: 4) {
            Text(value)
                .font(.system(size: 18, weight: .bold))
                .foregroundColor(color)
            Text(label)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Request Row

struct RequestRowView: View {
    let request: ChargingRequest

    private var statusColor: Color {
        switch request.status {
        case .completed:  return .green
        case .inProgress: return .blue
        case .cancelled:  return .red
        }
    }

    private var typeIcon: String {
        switch request.type {
        case .mobileDriver: return "car.fill"
        case .fixedCharger: return "bolt.fill"
        }
    }

    private var typeColor: Color {
        switch request.type {
        case .mobileDriver: return .green
        case .fixedCharger: return .blue
        }
    }

    var body: some View {
        HStack(spacing: 14) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(typeColor.opacity(0.12))
                    .frame(width: 42, height: 42)
                Image(systemName: typeIcon)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(typeColor)
            }

            // Text info
            VStack(alignment: .leading, spacing: 3) {
                Text(request.title)
                    .font(.system(size: 15, weight: .semibold))
                Text(request.subtitle)
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Text(request.date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Right side
            VStack(alignment: .trailing, spacing: 5) {
                Text(request.status.rawValue)
                    .font(.caption)
                    .fontWeight(.semibold)
                    .foregroundColor(statusColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(statusColor.opacity(0.12))
                    .cornerRadius(6)

                if request.kWh > 0 {
                    Text("\(request.kWh) kWh")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    MyRequestsView()
}
