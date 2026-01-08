//
//  MockCommentsService.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

@testable import CommentsListApp
import Foundation

final class MockCommentsService: CommentsServiceProtocol {

    var result: Result<[Comment], Error>!

    func fetchComments() async throws -> [Comment] {
        try result.get()
    }
}
