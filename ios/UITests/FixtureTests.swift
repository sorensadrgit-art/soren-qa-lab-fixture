import XCTest
final class FixtureTests: XCTestCase {
    func testNativeInteraction() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.staticTexts["qa-title"].waitForExistence(timeout: 15))
        XCTAssertEqual(app.staticTexts["qa-count"].label, "Count: 0")
        app.buttons["qa-increment"].tap()
        XCTAssertEqual(app.staticTexts["qa-count"].label, "Count: 1")
        let attachment = XCTAttachment(screenshot: app.screenshot())
        attachment.name = "Native interaction verified"
        attachment.lifetime = .keepAlways
        add(attachment)
    }
}
