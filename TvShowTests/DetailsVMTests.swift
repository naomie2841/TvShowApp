//
//  DetailsVMTests.swift
//  TvShow
//
//  Created by Naomie Mimouni on 28/09/2025.
//

import XCTest
@testable import TvShow

@MainActor
final class DetailsVMTests: XCTestCase {

    var vm: DetailsVM!
    var mockService: TMDBServiceMock!

    override func setUp() {
        super.setUp()
        mockService = TMDBServiceMock.shared
        MockData.videos = [
            Video(name: "Trailer 1", key: "abcd1234", type: "Trailer", id: "1")
        ]
        vm = DetailsVM(service: mockService)
    }

    override func tearDown() {
        vm = nil
        mockService = nil
        super.tearDown()
    }

    func testLoadVideos_ForMovie() async {
        let media = Media(id: 1, title: "Movie 1", mediaType: .movie)
        await vm.loadVideos(media: media)
        XCTAssertEqual(vm.videos?.count, 1)
        XCTAssertEqual(vm.videos?.first?.type?.lowercased(), "trailer")
        XCTAssertFalse(vm.isLoading)
    }

    func testLoadVideos_ForTVShow() async {
        let media = Media(id: 2, title: "TV Show 1", mediaType: .tvShow)
        await vm.loadVideos(media: media)
        XCTAssertEqual(vm.videos?.count, 1)
        XCTAssertEqual(vm.videos?.first?.type?.lowercased(), "trailer")
        XCTAssertFalse(vm.isLoading)
    }
}
