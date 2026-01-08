//
//  PostViewModel.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

@testable import CommentsListApp
import XCTest

@MainActor
final class PostsViewModelTests: XCTestCase {

    func test_load_success_updatesStateToLoaded() async {
        let provider = MockCommentsProvider()
        provider.result = .success([
            Comment(postId: 1, id: 1, name: "A", email: "a@test.com", body: "Body"),
            Comment(postId: 2, id: 2, name: "B", email: "b@test.com", body: "Body")
        ])

        let viewModel = PostViewModel(provider: provider)

        await viewModel.load()

        if case .loaded(let postIds) = viewModel.state {
            XCTAssertEqual(postIds, [1, 2])
        } else {
            XCTFail("Expected loaded state")
        }
    }

    func test_load_failure_updatesStateToFailed() async {
        let provider = MockCommentsProvider()
        provider.result = .failure(URLError(.notConnectedToInternet))

        let viewModel = PostViewModel(provider: provider)

        await viewModel.load()

        if case .failed = viewModel.state {
            XCTAssertTrue(true)
        } else {
            XCTFail("Expected failed state")
        }
    }
}
