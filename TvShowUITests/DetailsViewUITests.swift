
import XCTest

final class DetailsViewUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        
        // Mock data pour que DetailsView ait une carte à afficher
        app.launchEnvironment["USE_MOCK"] = "1"
        app.launch()
    }

    func testDetailsView_DisplaysContent() {
        // Open first Card from HomePage
        let firstCard = app.descendants(matching: .any)["MediaCard_1"].firstMatch
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5))
        firstCard.tap()
        
        // Tap on DetailsView
        let detailsView = app.scrollViews["DetailsView"]
        XCTAssertTrue(detailsView.waitForExistence(timeout: 5))
        
        // Check if there is title
        let titleLabel = detailsView.staticTexts[MockData.mockMovies.first?.title ?? "No title"]
        XCTAssertTrue(titleLabel.exists)
        
        // Vérifie que le bouton favorite existe et peut être tapé
        let favoriteButton = detailsView.buttons["FavoriteButton_1"]
        XCTAssertTrue(favoriteButton.exists)
        favoriteButton.tap()
        
        // Vérifie que le bouton Share existe
        let shareButton = detailsView.buttons["ShareButton_1"]
        XCTAssertTrue(shareButton.exists)
    }

}
