import SwiftUI

struct FavoriteButton: View {

    let isFavorite: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(
                systemName: isFavorite
                    ? "heart.fill"
                    : "heart"
            )
            .font(.title3)
            .foregroundStyle(isFavorite ? .red : .secondary)
            .frame(width: 40, height: 40)
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .accessibilityLabel(
            isFavorite ? "Remove from favourites" : "Add to favourites"
        )
    }
}
