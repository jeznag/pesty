import AppKit
import XCTest
@testable import Pesty

final class WindowLevelTests: XCTestCase {
    /// Focus Bear's routine window floats at 999 and its covers on other displays at 1499.
    private let highestFullScreenAppLevel = 1499

    func testBarOpensAboveFullScreenRoutineWindows() {
        XCTAssertGreaterThan(PestyWindowLevel.bar.rawValue, highestFullScreenAppLevel)
        XCTAssertGreaterThan(PestyWindowLevel.persistentBar.rawValue, NSWindow.Level.screenSaver.rawValue)
        XCTAssertGreaterThan(PestyWindowLevel.toast.rawValue, highestFullScreenAppLevel)
    }

    func testEditorStaysAboveTheBarAndPersistentBarBelowIt() {
        XCTAssertGreaterThan(PestyWindowLevel.editor, PestyWindowLevel.bar)
        XCTAssertLessThan(PestyWindowLevel.persistentBar, PestyWindowLevel.bar)
    }
}
