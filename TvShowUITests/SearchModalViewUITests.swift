//
//  SearchViewModal.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//
import XCTest

final class SearchModalViewUITests: XCTestCase {
    
    private var app: XCUIApplication!
    
    override func setUpWithError() throws {
        continueAfterFailure = false
        app = XCUIApplication()
        // Force mock
        app.launchEnvironment["USE_MOCK"] = "1"
        app.launch()
    }
    
    func testSearchModal_DisplaysResults_WhenTypingQuery() {
        // open modal search
        app.buttons["SearchButton"].tap()
        
        // check the view is open
        XCTAssertTrue(app.navigationBars["Search"].waitForExistence(timeout: 2))
        
        let searchField = app.textFields["Search..."]
        XCTAssertTrue(searchField.exists)
        
        searchField.tap()
        searchField.typeText("war")
        
        let firstCard = app.descendants(matching: .any)["MediaCard_1"]
        XCTAssertTrue(firstCard.waitForExistence(timeout: 5))
    }
    
    func testSearchModal_NavigateToDetails() {
        app.buttons["SearchButton"].tap()
        XCTAssertTrue(app.navigationBars["Search"].waitForExistence(timeout: 2))
        
        let searchField = app.textFields["Search..."]
        searchField.tap()
        searchField.typeText("wed")
        
        sleep(3)
    
        let wednesdayCard = app.descendants(matching: .any)["MediaCard_101"].firstMatch
        XCTAssertTrue(wednesdayCard.waitForExistence(timeout: 5))
        
    
        wednesdayCard.coordinate(withNormalizedOffset: CGVector(dx: 0.5, dy: 0.5)).tap()
        
        XCTAssertTrue(app.scrollViews["DetailsView"].waitForExistence(timeout: 5))
    }
}

