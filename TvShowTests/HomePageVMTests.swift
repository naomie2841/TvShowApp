//
//  HomePagfVMTests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest
@testable import TvShow

// MARK: - HomePageVM Tests
@MainActor
final class HomePageVMTests: XCTestCase {
    
    var sut: HomePageVM!
    var mockService: TMDBServiceMock!
    
    override func setUp() {
        super.setUp()
        mockService = TMDBServiceMock()
        sut = HomePageVM(service: mockService)
    }
    
    override func tearDown() {
        sut = nil
        mockService = nil
        super.tearDown()
    }
    
    // MARK: - Initial State Tests
    
    func testInitialState_ShouldBeEmpty() {
        // Then
        XCTAssertTrue(sut.movies.isEmpty, "Movies should be empty initially")
        XCTAssertTrue(sut.tvShows.isEmpty, "TV shows should be empty initially")
        XCTAssertNil(sut.errorMessage, "Error message should be nil initially")
    }
    
    // MARK: - Fetch Content Success Tests
    
    func testFetchContent_Success_ShouldPopulateData() async {
        MockData.reset()
        // When
        await sut.fetchContent()
        
        // Then
        XCTAssertEqual(sut.movies.count, 3, "Should have 3 movies")
        XCTAssertEqual(sut.tvShows.count, 3, "Should have 3 TV shows")
        XCTAssertNil(sut.errorMessage, "Should have no error message")
        
        // Verify specific data
        XCTAssertEqual(sut.movies.first?.title, "War of the Worlds")
        XCTAssertEqual(sut.tvShows.first?.title, "Wednesday")
    }
    
    func testFetchContent_EmptyResponse_ShouldHandleEmpty() async {
        // Given
        MockData.mockMovies = []
        MockData.mockTVShows = []
        
        // When
        await sut.fetchContent()
        
        // Then
        XCTAssertTrue(sut.movies.isEmpty, "Movies should remain empty")
        XCTAssertTrue(sut.tvShows.isEmpty, "TV shows should remain empty")
        XCTAssertNil(sut.errorMessage, "Should have no error for empty response")
    }
    
    // MARK: - Fetch Content Error Tests
    
    func testFetchContent_NetworkError_ShouldSetErrorMessage() async {
        // Given
        mockService.shouldThrowError = true
        mockService.errorToThrow = NetworkError.noInternetConnection
        
        // When
        await sut.fetchContent()
        
        // Then
        XCTAssertTrue(sut.movies.isEmpty, "Movies should remain empty on error")
        XCTAssertTrue(sut.tvShows.isEmpty, "TV shows should remain empty on error")
        XCTAssertNotNil(sut.errorMessage, "Should have error message")
        XCTAssertEqual(sut.errorMessage, NetworkError.noInternetConnection.localizedDescription)
    }
    
    func testFetchContent_APIError_ShouldSetErrorMessage() async {
        // Given
        mockService.shouldThrowError = true
        mockService.errorToThrow = NetworkError.serverError
        
        // When
        await sut.fetchContent()
        
        // Then
        XCTAssertNotNil(sut.errorMessage, "Should have error message")
        XCTAssertEqual(sut.errorMessage,  NetworkError.serverError.localizedDescription)
    }

}
