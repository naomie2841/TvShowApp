//
//  FavoriteManagerTests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest
@testable import TvShow

final class FavoritesManagerTests: XCTestCase {

    var manager: FavoritesManager!

    override func setUp() {
        super.setUp()
        manager = FavoritesManager()
        manager.clearAll() // clean slate before each test
    }

    override func tearDown() {
        manager.clearAll()
        manager = nil
        super.tearDown()
    }

    func testAddFavorite() {
        let media = Media(id: 1, title: "Movie 1", mediaType: .movie)
        let added = manager.add(media)
        XCTAssertTrue(added)
        XCTAssertTrue(manager.isFavorite(id: 1))
        XCTAssertEqual(manager.getAll().count, 1)
    }

    func testAddDuplicateFavorite() {
        let media = Media(id: 1, title: "Movie 1", mediaType: .movie)
        manager.add(media)
        let addedAgain = manager.add(media)
        XCTAssertFalse(addedAgain)
        XCTAssertEqual(manager.getAll().count, 1)
    }

    func testRemoveFavorite() {
        let media = Media(id: 1, title: "Movie 1", mediaType: .movie)
        manager.add(media)
        let removed = manager.remove(id: 1)
        XCTAssertTrue(removed)
        XCTAssertFalse(manager.isFavorite(id: 1))
        XCTAssertEqual(manager.getAll().count, 0)
    }

    func testRemoveNonExistingFavorite() {
        let removed = manager.remove(id: 999)
        XCTAssertFalse(removed)
    }

    func testPersistence() {
        let media = Media(id: 1, title: "Movie 1", mediaType: .movie)
        manager.add(media)

        // simulate new instance
        let newManager = FavoritesManager()
        XCTAssertTrue(newManager.isFavorite(id: 1))
        XCTAssertEqual(newManager.getAll().count, 1)
    }
}
