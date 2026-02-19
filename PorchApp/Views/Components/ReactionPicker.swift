import SwiftUI

struct ReactionPicker: View {
    let selectedReaction: Reaction.ReactionType?
    let onSelect: (Reaction.ReactionType) -> Void

    var body: some View {
        HStack(spacing: PorchSpacing.md) {
            ForEach(Reaction.ReactionType.allCases, id: \.self) { type in
                Button {
                    onSelect(type)
                } label: {
                    VStack(spacing: PorchSpacing.xs) {
                        Text(type.rawValue)
                            .font(.title2)
                            .scaleEffect(selectedReaction == type ? 1.2 : 1.0)
                        Text(type.label)
                            .font(PorchTypography.small)
                            .foregroundStyle(PorchColor.stone)
                    }
                    .padding(PorchSpacing.sm)
                    .background(selectedReaction == type ? PorchColor.terracotta.opacity(0.15) : Color.clear)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .animation(.spring(duration: 0.3), value: selectedReaction)
            }
        }
        .padding(PorchSpacing.sm)
        .background(PorchColor.warm)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
