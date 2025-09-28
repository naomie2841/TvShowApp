//
//  HomePageUITests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest

final class HomePageUITests: XCTestCase {

    var app: XCUIApplication!

    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        app.launch()
    }

    func testHomePageUIElements() throws {
        // Vérifie que les sections sont visibles
        XCTAssertTrue(app.staticTexts["Popular TV Shows"].exists)
        XCTAssertTrue(app.staticTexts["Popular Movies"].exists)
    }
    
    func testNavigationToDetails() throws {
        let firstMediaCard = app.scrollViews.firstMatch
        XCTAssertTrue(firstMediaCard.exists)
        firstMediaCard.tap()
        
        // Display DetailsView
        XCTAssertTrue(app.scrollViews["DetailsView"].waitForExistence(timeout: 5))
        
    }
}
