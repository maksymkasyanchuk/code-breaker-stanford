import SwiftUI

/// A peg related view to display different types of pegs.
struct PegView: View {
    @Binding var game: CodeBreaker
    var code: Code
    
    var body: some View {
        ForEach(code.pegs.indices, id: \.self) { value in
            let pegByIndex: String = code.pegs[value]
            
            RoundedRectangle(cornerRadius: Constants.cornerRadius)
                .foregroundStyle(
                    Color.deriveColorByString(from: pegByIndex) ?? .clear
                )
                .overlay {
                    // Draw the empty outlined pegs for guess attempts.
                    if pegByIndex == Constants.pegMissing {
                        RoundedRectangle(cornerRadius: Constants.cornerRadius)
                            .strokeBorder(Color.gray)
                    } else {
                        // Display emojis when game mode is emoji.
                        if game.gameMode == .emojis {
                            Text(pegByIndex)
                                .font(.largeTitle)
                        }
                    }
                }
                // A contentShape makes the multi-touch event work when Constants.missingPeg is passed.
                .contentShape(Rectangle())
                .aspectRatio(Constants.pegAspectRatio, contentMode: .fit)
                .onTapGesture {
                    if code.kind == .guess {
                        game.changeGuessPeg(at: value)
                    }
                }
                .glassEffect(in: .rect(cornerRadius: Constants.glassEffectCornerRadius))
        }
    }
}

/// An extension for Color struct to enable string-to-color conversion.
extension Color {
    static var colorString: [String: Color] {
        return [
            "blue": .blue,
            "brown": .brown,
            "cyan": .cyan,
            "gray": .gray,
            "green": .green,
            "indigo": .indigo,
            "mint": .mint,
            "orange": .orange,
            "pink": .pink,
            "purple": .purple,
            "red": .red,
            "teal": .teal,
            "yellow": .yellow
        ]
    }
    
    static func deriveColorByString(from name: String) -> Color? {
        for key in colorString.keys {
            if name == key {
                return colorString[name]
            }
        }
        
        return nil
    }
}
