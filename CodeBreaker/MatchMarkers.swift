import SwiftUI

enum Match {
    case nomatch, exact, inexact
}

struct MatchMarkers: View {
    var matches: [Match]
    let columns = Array(repeating: GridItem(.flexible(maximum: 25), spacing: 2), count: 3)
    
    var body: some View {
        /*
         LazyVGrid initially arranges its child views vertically, creating items only when needed.
         
         The reason why we didn't use a default Grid here, is because its static and we are not
         going to be able to append the new row whenever new items arrive.
         
         There should be a way to display the markers one by one in this order
             0 2 4
             1 3 5
         */
        LazyVGrid(columns: columns, alignment: .leading, spacing: 1.5) {
            ForEach(matches.indices, id: \.self) { index in
                matchMarker(peg: index)
            }
        }
    }
    
    /*
     ViewBuilder marks a function as a function that builds certain views.
     
     We can omit the return keyword when we add the @ViewBuilder to a function.
     It is more of a preference case usually to either do return statement or define a @ViewBuilder.
     */
    @ViewBuilder
    func matchMarker(peg: Int) -> some View {
        // $0 marks a first argument for the function.
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .nomatch }
        
        Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: 2)
            .aspectRatio(1, contentMode: .fit)
            .scaledToFit()
    }
}

struct Pegs: View {
    let colors: [Color]
    
    var body: some View {
       ForEach(colors.indices, id: \.self) { index in
           Circle()
               .fill(colors[index])
               .strokeBorder(Color.primary, lineWidth: 2)
               .aspectRatio(1, contentMode: .fit)
               .frame(width: 50,  height: 50)
       }
    }
}

struct MatchMarkersPreview: View {
    let metchMarkers: MatchMarkers
    let pegs: Pegs
    
    var body: some View {
        HStack {
            pegs
            HStack {
                metchMarkers
            }
        }
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 20) {
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact, .inexact, .exact, .exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black, .black, .black]),
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .inexact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.exact, .exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact, .exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact]),
            pegs: Pegs(colors: [.black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact, .exact, .exact, .inexact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact]),
            pegs: Pegs(colors: [.black, .black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.inexact, .exact, .exact, .exact]),
            pegs: Pegs(colors: [.black])
        )
        MatchMarkersPreview(
            metchMarkers: MatchMarkers(matches: [.exact]),
            pegs: Pegs(colors: [.black, .black, .black, .black])
        )
    }
    .padding()
}
