import SwiftUI

struct PostDetailView: View {

    let post: Post

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {

                Text(post.title.capitalized)
                    .font(.title2)
                    .bold()

                HStack {
                    Label("Post \(post.id)", systemImage: "doc.text")
                    Spacer()
                    Label("User \(post.userId)", systemImage: "person")
                }
                .font(.caption)
                .foregroundStyle(.secondary)

                Divider()

                Text("Description")
                    .font(.headline)

                Text(post.body.capitalized)
                    .font(.body)

                Spacer()
            }
            .padding()
        }
        .navigationTitle("Post Details")
        .navigationBarTitleDisplayMode(.inline)
    }
}
