# ChartLab

ChartLab is an iOS demo that uses SwiftUI and Apple's Swift Charts framework to visualize sample client payments. Each launch generates one sample payment per day for the last 90 days, with a randomly chosen client and amount.

## Screenshots

The iPhone 17 screenshots show the top of the dashboard and the weekly and share charts farther down.

<p>
  <img src="docs/screenshots/earnings-overview.png" width="280" alt="ChartLab dashboard showing total earnings by client and the daily earnings trend with its average line">
  <img src="docs/screenshots/weekly-and-share.png" width="280" alt="ChartLab dashboard showing weekly earnings as stacked bars and each client's share of earnings as a donut chart">
</p>

## Charts

| Chart | What it shows |
| --- | --- |
| Per client | Total earnings for each client in a bar chart. |
| Daily earnings | A scrollable line and area chart with a dashed average line. Select a day to see its client and payment amount. |
| Weekly, by client | Stacked bars showing how much each client contributed to each week's earnings. |
| Share of earnings | A donut chart showing each client's share of total earnings. |

## Run locally

1. Open `SwiftChartsDemo.xcodeproj` in an Xcode version that supports the project's iOS 27.2 deployment target.
2. Select the `SwiftChartsDemo` scheme and an iOS 27.2 or later simulator.
3. Press **⌘R** to build and run.
