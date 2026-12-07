import Foundation

typealias Peg = String

enum GameMode: CaseIterable {
    case emojis
    case colors
}

struct CodeBreaker {
    var masterCode: Code
    var guess: Code
    var attempts: [Code] = []
    var pegChoices: [Peg]
    
    var gameMode: GameMode? {
        pegChoices == Constants.pegSupportedEmojis ? GameMode.emojis : GameMode.colors
    }
    
    init(pegChoices: [Peg] = []) {
        self.masterCode = Code(kind: .master, pegs: pegChoices)
        self.guess = Code(kind: .guess, pegs: pegChoices)
        self.pegChoices = pegChoices
        masterCode.randomize(from: pegChoices, &guess.pegs)
    }
    
    mutating func attemptGuess() {
        var attempt = guess
        attempt.kind = .attempt(guess.match(against: masterCode))
        
        if !ignore(attempt: attempt, in: attempts) {
            attempts.append(attempt)
        }
    }
    
    mutating func changeGuessPeg(at index: Int) {
        let existingPeg = guess.pegs[index]
        
        if let indexOfExistingPegInPegChoices = pegChoices.firstIndex(of: existingPeg) {
            let newPeg = pegChoices[(indexOfExistingPegInPegChoices + 1) % pegChoices.count]
            guess.pegs[index] = newPeg
        } else {
            guess.pegs[index] = pegChoices.first ?? Constants.pegMissing
        }
    }
    
    /// Refreshes the game scene. Cleanup is applied to guess and attempts. Master code appears as a new combination. Peg choices are refreshed based on game mode.
    mutating func refreshScene() {
        // Because Game Mode is randomly set at the Code Breaker's call site, I decided to refresh the pegChoices based on Bool.random() result.
        // Whenever pegChoices are Constants.supportedEmojis or Constants.supportedColors Game Mode is going to be evaluated accordingly.
        pegChoices = Bool.random() ? Constants.pegSupportedEmojis : Constants.pegSupportedColors
        attempts.removeAll()
        guess.pegs = Array(repeating: Constants.pegMissing, count: pegChoices.count)
        masterCode.randomize(from: pegChoices, &guess.pegs)
    }

    /// Ignores the current attempt if the similar attempt already exists and if the user hasn't made any peg choice.
    func ignore(attempt currentAttempt: Code, in currentAttempts: [Code]) -> Bool {
        let noPegsChosen = currentAttempt.pegs.contains { $0 == Constants.pegMissing }
        let attemptAlreadyExists = currentAttempts.contains { $0 == currentAttempt }
        
        return noPegsChosen || attemptAlreadyExists ? true : false
    }
}

struct Code: Equatable {
    var kind: Kind
    var pegs: [Peg]
    
    init(kind: Kind, pegs: [Peg]) {
        self.kind = kind
        self.pegs = Array(repeating: Constants.pegMissing, count: pegs.count)
    }
    
    enum Kind: Equatable {
        case master
        case guess
        case attempt([Match])
    }

    // Generally, it makes no sense to return matches for guess and master code
    // so we do not want to return an empty list and take up the view space with nothingness
    // but just do nil
    var matches: [Match]? {
        switch kind {
        case .attempt(let matches): return matches
        default: return nil
        }
    }
    
    mutating func randomize(from pegChoices: [Peg], _ guessPegs: inout [Peg]) {
        let lowerBound: UInt32 = 3
        let upperBound: UInt32 = 7
        let randomWithinLowerAndUpperBounds = arc4random_uniform(upperBound - lowerBound) + lowerBound
        
        for pegChoice in pegChoices.indices {
            pegs = Array(repeating: pegChoices[pegChoice], count: Int(randomWithinLowerAndUpperBounds))
            guessPegs = Array(repeating: pegChoices[pegChoice], count: Int(randomWithinLowerAndUpperBounds))
        }
        
        for peg in pegs.indices {
            pegs[peg] = pegChoices.randomElement() ?? Constants.pegMissing
            guessPegs[peg] = Constants.pegMissing
        }
    }
    
    func match(against otherCode: Code) -> [Match] {
        var pegsToMatch = otherCode.pegs
        
        let backwardsExactMatches = pegs.indices.reversed().map { index in
            if pegsToMatch.count > index, pegsToMatch[index] == pegs[index] {
                pegsToMatch.remove(at: index)
                return Match.exact
            } else {
                return .nomatch
            }
        }
        
        let exactMatches = Array(backwardsExactMatches.reversed())
        
        return pegs.indices.map { index in
            if exactMatches[index] != .exact, let matchIndex = pegsToMatch.firstIndex(of: pegs[index]) {
                pegsToMatch.remove(at: matchIndex)
                return .inexact
            } else {
                return exactMatches[index]
            }
        }
    }
}
