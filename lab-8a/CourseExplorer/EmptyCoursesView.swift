import SwiftUI

struct EmptyCoursesView: View {
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "book.closed")
                .font(.system(size: 55))
                .foregroundStyle(.secondary)

            Text("No Courses Available")
                .font(.title3.weight(.bold))

            Text("There are currently no courses to display. Please check back later.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    EmptyCoursesView()
}
