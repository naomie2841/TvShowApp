//
//  SearchVMTests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest
@testable import TvShow

@MainActor
final class SearchVMTests: XCTestCase {

    var mockService: TMDBServiceMock!
    var sut: SearchVM!

    override func setUp() {
        super.setUp()
        mockService = TMDBServiceMock()
        sut = SearchVM(service: mockService)
    }

    override func tearDown() {
        mockService = nil
        sut = nil
        super.tearDown()
    }

    func testSearchMovies_Success() async {
        // Given
        sut.selectedType = .movie
        sut.query = "Get"


        // When
        await sut.search(query: "Get", type: .movie)

        // Then
        XCTAssertFalse(sut.results.isEmpty)
        XCTAssertTrue(sut.results.allSatisfy { $0.mediaType == .movie }, "All results should be of type Movie")
        XCTAssertNil(sut.error)
        XCTAssertFalse(sut.isLoading)
    }

    func testSearchTVShows_Success() async {
        // Given
        sut.selectedType = .tvShow
        sut.query = "wed"
        
        // When
        await sut.search(query: "wed", type: .tvShow)
        
        // Then
        XCTAssertFalse(sut.results.isEmpty, "Results should not be empty")
        XCTAssertTrue(sut.results.allSatisfy { $0.mediaType == .tvShow }, "All results should be of type TV Show")
        XCTAssertNil(sut.error, "Error should be nil")
    }


    func testSearchAll_Success() async {
        sut.query = "a"

        await sut.search(query: "a", type: nil)

        XCTAssertGreaterThanOrEqual(sut.results.count, 2)
        XCTAssertNil(sut.error)
    }

    func testSearch_Error() async {
        mockService.shouldThrowError = true
        mockService.errorToThrow = NetworkError.noInternetConnection

        await sut.search(query: "batman", type: .movie)

        XCTAssertTrue(sut.results.isEmpty)
        XCTAssertEqual(sut.error, NetworkError.noInternetConnection.localizedDescription)
    }
}
