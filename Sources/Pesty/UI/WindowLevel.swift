import AppKit

/// Where Pesty's panels float. `.modalPanel` and `.floating` sit below full-screen focus and
/// routine apps (Focus Bear raises its routine window to 999 and covers other displays at 1499),
/// so the paste bar opened behind them exactly when it was needed. The assistive-technology level
/// clears those; panels ordered in later win the tie with VoiceOver's own captions.
enum PestyWindowLevel {
    static let bar = NSWindow.Level(rawValue: Int(CGWindowLevelForKey(.assistiveTechHighWindow)))
    /// A bar that stays open on click-outside sits just under one that closes, as it did before.
    static let persistentBar = bar - 1
    /// The clip editor opens from the bar and must stay above it.
    static let editor = bar + 1
    static let toast = bar
}
