//
//  FavoriteViewModalTests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest

final class FavoritesModalViewUITests: XCTestCase {

    private var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launchEnvironment["USE_MOCK"] = "1"
        app.launch()
    }

    func testFavoritesModal_DisplaysFavorites() {
        addFavorite()
        app.buttons["FavoritesButton"].tap()
        XCTAssertTrue(app.navigationBars["Favorites"].waitForExistence(timeout: 2))
        
        let firstCardFromFavoritesModal = app.descendants(matching: .any)["MediaCard_1"]
        XCTAssertTrue(firstCardFromFavoritesModal.waitForExistence(timeout: 5))
    }

    
    func addFavorite() {
      let mockMedia = MockData.mockMovies.first!
      FavoritesManager.shared.add(mockMedia)
    }
}
