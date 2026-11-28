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
        x: .value("Week", payment.date, unit: .weekOfYear),
        y: .value("Amount", payment.amount)
      )
      .foregroundStyle(by: .value("Client", payment.client))
    }
    .chartXAxis {
      AxisMarks(values: .stride(by: .month)) { _ in
        AxisGridLine()
        AxisValueLabel(format: .dateTime.month(.abbreviated))
      }
    }
    .chartYAxis {
      AxisMarks(format: .currency(code: "USD").precision(.fractionLength(0)))
    }
    .chartForegroundStyleScale(domain: Payment.clients)
    .frame(height: 220)
  }
}

#Preview {
  WeeklyClientChart(payments: Payment.samples)
}
