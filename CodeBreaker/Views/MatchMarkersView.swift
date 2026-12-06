import SwiftUI

enum Match {
    case nomatch
    case exact
    case inexact
}

struct MatchMarkersView: View {
    var matches: [Match]
    let columns = Array(repeating: GridItem(.flexible(maximum: Constants.alignmentMaximum), spacing: Constants.gridItemSpacing), count: Constants.columnsSize)
    
    var body: some View {
        /*
         LazyVGrid initially arranges its child views vertically, creating items only when needed.
         
         The reason why we didn't use a default Grid here, is because its static and we are not
         going to be able to append the new row whenever new items arrive.
         */
        LazyVGrid(columns: columns, alignment: .leading, spacing: Constants.lazyvgridSpacing) {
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
        // $0 marks a first argument of the closure.
        let exactCount = matches.count { $0 == .exact }
        let foundCount = matches.count { $0 != .nomatch }
        
        Circle()
            .fill(exactCount > peg ? Color.primary : Color.clear)
            .strokeBorder(foundCount > peg ? Color.primary : Color.clear, lineWidth: Constants.matchMarkersStrokeBorderLineWidth)
            .aspectRatio(Constants.matchMarkersAspectRatio, contentMode: .fit)
            .scaledToFit()
    }
}
