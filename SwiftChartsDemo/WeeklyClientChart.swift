//
//  WeeklyClientChart.swift
//  SwiftChartsDemo
//
//  Created by Almira Khafizova on 28.11.26.
//

import SwiftUI
import Charts

struct WeeklyClientChart: View {
  let payments: [Payment]
  
  var body: some View {
    Chart(payments) { payment in
      BarMark(
        x: .value("Client", payment.client),
        y: .value("Amount", payment.amount)
      )
    }
    .frame(height: 220)
  }
}


#Preview {
  WeeklyClientChart(payments: Payment.samples)
}
