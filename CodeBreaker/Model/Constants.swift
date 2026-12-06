import SwiftUI

/// Constant values that the app defines.
struct Constants {
    // MARK: App-wide constants
    
    static let cornerRadius: CGFloat = 10.0
    static let lowerBound: UInt32 = 3
    static let upperBound: UInt32 = 7
    static let randomWithinLowerAndUpperBounds = arc4random_uniform(upperBound - lowerBound) + lowerBound
    
    // MARK: Liquid Glass constants
    
    static let glassEffectCornerRadius: CGFloat = 16.0
    
    // MARK: Match Markers constants
    
    static let matchMarkersAspectRatio: CGFloat = 1.0
    static let matchMarkersStrokeBorderLineWidth: CGFloat = 2.0
    
    // MARK: Peg constants
    
    static let pegAspectRatio: CGFloat = 1.0
    static let pegMissing: Peg = "clear"
    static let pegSupportedColors = Array(Color.colorString.keys)
    static let pegSupportedEmojis = ["\u{1F600}",
                                 "\u{1F602}",
                                 "\u{1F60D}",
                                 "\u{1F914}",
                                 "\u{1F62D}",
                                 "\u{1F44D}",
                                 "\u{1F64F}",
                                 "\u{1F4AA}",
                                 "\u{1F680}",
                                 "\u{2764}\u{FE0F}",
                                 "\u{1F525}",
                                 "\u{1F389}",
                                 "\u{1F31F}",
                                 "\u{1F308}",
                                 "\u{26A1}\u{FE0F}",
                                 "\u{1F355}",
                                 "\u{1F369}",
                                 "\u{1F436}",
                                 "\u{1F431}",
                                 "\u{1F984}",
                                 "\u{1F916}",
                                 "\u{1F47B}",
                                 "\u{1F60E}",
                                 "\u{2705}",
                                 "\u{1F3B5}",
                                 "\u{1F4AF}",
                                 "\u{2B50}",
                                 "\u{1F3C6}",
                                 "\u{1F4A1}",
                                 "\u{1F30D}"]
    
    // MARK: Array constants
    
    static let columnsSize: Int = 3
    
    // MARK: GridItem constants
    
    static let gridItemSpacing: CGFloat = 2.0
    static let alignmentMaximum: CGFloat = 25.0
    
    // MARK: LazyVGrid constants
    
    static let lazyvgridSpacing: CGFloat = 1.5
    
    // MARK: Button constants
    
    static let buttonFontSizeSmall: CGFloat = 20.0
    static let buttonFontSizeMedium: CGFloat = 50.0
    static let buttonFontSizeLarge: CGFloat = 80.0
    static let buttonMinimumScaleFactor: CGFloat = 0.2
}
