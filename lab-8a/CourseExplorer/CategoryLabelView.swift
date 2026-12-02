import SwiftUI

struct CategoryLabelView: View {
    let category: String

    var body: some View {
        Text(category)
            .font(.caption.weight(.semibold))
            .foregroundStyle(.blue)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(
                Capsule()
                    .fill(Color.blue.opacity(0.10))
            )
    }
}

#Preview {
    CategoryLabelView(category: "iOS Development")
}
