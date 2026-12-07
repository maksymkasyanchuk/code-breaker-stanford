import SwiftUI

struct CodeBreakerView: View {
    @State var game = GameMode.allCases.randomElement() == .emojis ?
                      CodeBreaker(pegChoices: Constants.pegSupportedEmojis) :
                      CodeBreaker(pegChoices: Constants.pegSupportedColors)
    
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
        .font(.system(size: Constants.buttonFontSizeLarge))
        .minimumScaleFactor(Constants.buttonMinimumScaleFactor)
        .foregroundStyle(.black)
    }
    
    var refreshButton: some View {
        Button("Refresh") {
            withAnimation {
                game.refreshScene()
            }
        }
        .font(.system(size: Constants.buttonFontSizeSmall))
        .minimumScaleFactor(Constants.buttonMinimumScaleFactor)
        .buttonStyle(.glass)
    }
    
     @ViewBuilder
     func view(for code: Code) -> some View {
         VStack {
             HStack {
                 PegView(game: $game, code: code)
                 
                 // Create a clear Rectangle next to the guesses and put guess button on top of it.
                 // Or otherwise put the match markers on top of the Rectangle.
                 Rectangle().foregroundStyle(.clear).aspectRatio(Constants.aspectRatio, contentMode: .fit)
                     .overlay {
                         if let matches = code.matches {
                             MatchMarkersView(matches: matches)
                         } else {
                             if code.kind == .guess {
                                 guessButton
                             }
                         }
                     }
             }
         }
    }
}

#Preview {
    CodeBreakerView()
}
