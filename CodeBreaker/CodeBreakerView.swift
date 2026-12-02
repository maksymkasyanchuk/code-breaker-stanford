import SwiftUI
import Playgrounds

struct CodeBreakerView: View {
    @State var game = CodeBreaker(pegChoices: ["brown", "yellow", "orange", "black", "red", "green"])
    
    var body: some View {
        VStack {
            view(for: game.masterCode)
            ScrollView {
                view(for: game.guess)
                ForEach(game.attempts.indices.reversed(), id: \.self) { index in
                    view(for: game.attempts[index])
                }
            }
            HStack {
                refreshButton
            }
        }
        .padding()
    }
    
    var guessButton: some View {
        Button("Guess") {
            withAnimation {
                game.attemptGuess()
            }
        }
        .font(.system(size: 80))
        .minimumScaleFactor(0.2)
    }
    
    var refreshButton: some View {
        Button("Refresh") {
            withAnimation {
                game.refreshScene()
            }
        }
        .font(.system(size: 20))
        .minimumScaleFactor(0.2)
    }
    
     func view(for code: Code) -> some View {
         VStack {
             HStack {
                 ForEach(code.pegs.indices, id: \.self) { index in
                     let pegByIndex: String = code.pegs[index]
                     
                     RoundedRectangle(cornerRadius: 10)
                         .overlay {
                             if pegByIndex == Code.missing {
                                 RoundedRectangle(cornerRadius: 10)
                                     .strokeBorder(Color.gray)
                             }
                         }
                         .contentShape(Rectangle()) // contentShape makes the multi-touch event work when Code.missing is passed
                         .aspectRatio(1, contentMode: .fit)
                         .foregroundStyle(Color.deriveColorByString(name: pegByIndex) ?? .clear)
                         .onTapGesture {
                             if code.kind == .guess {
                                 game.changeGuessPeg(at: index)
                             }
                         }
                 }
                 MatchMarkers(matches: code.matches)
                     .overlay { // read about this little .overlay view modifier
                         if code.kind == .guess {
                             guessButton
                         }
                     }
             }
         }
    }
}

extension Color {
    private static var colorString: [String: Color] {
        return [
            "black": .black,
            "blue": .blue,
            "brown": .brown,
            "clear": .clear,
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
            "white": .white,
            "yellow": .yellow
        ]
    }
    
    static func deriveColorByString(name: String) -> Color? {
        for key in colorString.keys {
            if name == key {
                return colorString[name]
            }
        }
        
        return nil
    }
}

#Preview {
    CodeBreakerView()
}
