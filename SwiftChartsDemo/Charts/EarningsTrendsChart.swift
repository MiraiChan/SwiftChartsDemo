//
//  EarningsTrendsChart.swift
//  SwiftChartsDemo
//
//  Created by Almira Khafizova on 27.11.26.
//

import SwiftUI
import Charts

struct EarningsTrendChart: View {
  let payments: [Payment]
  
  @State private var selectedDate: Date?
  
  private var average: Double {
    payments.map(\.amount).reduce(0, +) / Double(payments.count)
  }
  
  private var selectedPayment: Payment? {
    guard let selectedDate else { return nil }
    return payments.first { Calendar.current.isDate($0.date, inSameDayAs: selectedDate) }
  }
  
  var body: some View {
    Chart {
      ForEach(payments) { payment in
        LineMark(
          x: .value("Day", payment.date, unit: .day),
          y: .value("Amount", payment.amount)
        )
        .interpolationMethod(.catmullRom)
        
        AreaMark(
          x: .value("Day", payment.date, unit: .day),
          y: .value("Amount", payment.amount)
        )
        .interpolationMethod(.catmullRom)
        .foregroundStyle(.blue.opacity(0.15))
      }
      
      RuleMark(y: .value("Average", average))
        .foregroundStyle(.orange)
        .lineStyle(StrokeStyle(lineWidth: 1, dash: [5, 3]))

        .annotation(position: .top, alignment: .trailing) {
          Text("Average \(average, format: .currency(code: "USD").precision(.fractionLength(0)))")
            .font(.caption)
            .foregroundStyle(.orange)
        }
      
      if let selectedPayment {

        RuleMark(x: .value("Day", selectedPayment.date, unit: .day))
          .foregroundStyle(.secondary)
          .annotation(
            position: .top,
            overflowResolution: .init(x: .fit(to: .chart), y: .fit(to: .chart))
          ) {
            VStack {
              Text(selectedPayment.client)
                .font(.caption.bold())
              Text(selectedPayment.amount, format: .currency(code: "USD"))
                .font(.caption)
            }
            .padding(6)
            .background(.background.secondary, in: .rect(cornerRadius: 8))
          }
        
        PointMark(
          x: .value("Day", selectedPayment.date, unit: .day),
          y: .value("Amount", selectedPayment.amount)
        )
        .symbolSize(80)
      }
    }
    .chartXSelection(value: $selectedDate)
    .chartScrollableAxes(.horizontal)
    .chartXVisibleDomain(length: 3600 * 24 * 30)
    .chartScrollPosition(initialX: Date.now)
    .frame(height: 220)
  }
}

#Preview {
  EarningsTrendChart(payments: Payment.samples)
}
