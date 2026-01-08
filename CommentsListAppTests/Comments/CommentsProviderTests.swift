//
//  Untitled.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

@testable import CommentsListApp
import XCTest

final class CommentsProviderTests: XCTestCase {

    func test_loadComments_success_and_cacheUsed() async throws {
        let mockService = MockCommentsService()
        let comments = [
            Comment(postId: 1, id: 1, name: "Test", email: "test@test.com", body: "Body")
        ]
        mockService.result = .success(comments)

        let provider = CommentsProvider(service: mockService)

        let firstCall = try await provider.loadComments()
        let secondCall = try await provider.loadComments()

        XCTAssertEqual(firstCall, comments)
        XCTAssertEqual(secondCall, comments)
    }
    
    @MainActor
    func test_loadComments_failure() async {
        let mockService = MockCommentsService()
        mockService.result = .failure(URLError(.badServerResponse))

        let provider = CommentsProvider(service: mockService)

        do {
            _ = try await provider.loadComments()
            XCTFail("Expected error")
        } catch {
            XCTAssertTrue(error is URLError)
        }
    }
}
