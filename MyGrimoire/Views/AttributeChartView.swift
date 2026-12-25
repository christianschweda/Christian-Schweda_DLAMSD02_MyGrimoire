import SwiftUI
import Charts

/// Balkendiagramm mit dem Anteil jedes Attributs an seiner Höchstpunktzahl.
struct AttributeChartView: View {
    let ranking: [AttributePoints]

    var body: some View {
        Chart(ranking) { entry in
            BarMark(
                x: .value("Anteil", entry.share),
                y: .value("Attribut", entry.attribute.displayName)
            )
            .foregroundStyle(entry.attribute.color)
            .cornerRadius(4)
            .annotation(position: .trailing) {
                Text(percentText(entry.share))
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .accessibilityLabel(Text(entry.attribute.displayName))
            .accessibilityValue(Text(percentText(entry.share)))
        }
        .chartXScale(domain: 0...1.15)
        .chartXAxis {
            AxisMarks(values: [0, 0.25, 0.5, 0.75, 1]) { value in
                AxisGridLine()
                AxisValueLabel {
                    if let share = value.as(Double.self) {
                        Text(percentText(share))
                    }
                }
            }
        }
        .frame(height: 260)
    }

    private func percentText(_ share: Double) -> String {
        share.formatted(.percent.precision(.fractionLength(0)))
    }
}
