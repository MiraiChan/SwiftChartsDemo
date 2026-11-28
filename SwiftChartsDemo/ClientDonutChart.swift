//
//  ClientDonutChart.swift
//  SwiftChartsDemo
//
//  Created by Almira Khafizova on 28.11.26.
//

import SwiftUI
import Charts

struct ClientDonutChart: View {
  let payments: [Payment]
  
  private var totals: [(client: String, total: Double)] {
    Dictionary(grouping: payments, by: \.client)
      .map { (client: $0.key, total: $0.value.map(\.amount).reduce(0, +)) }
      .sorted { $0.total > $1.total }
  }
  
  var body: some View {
    Chart(totals, id: \.client) { entry in
      SectorMark(
        angle: .value("Amount", entry.total),
        innerRadius: .ratio(0.6),
        angularInset: 2
      )
      .cornerRadius(4)
      .foregroundStyle(by: .value("Client", entry.client))
    }
    .chartForegroundStyleScale(domain: totals.map(\.client))
    .frame(height: 220)
  }
}

#Preview {
  ClientDonutChart(payments: Payment.samples)
}
