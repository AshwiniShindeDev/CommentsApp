//
//  Untitled.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

@testable import CommentsListApp
import Foundation

final class MockCommentsProvider: CommentsProviderProtocol {

    var result: Result<[Comment], Error>!

    func loadComments() async throws -> [Comment] {
        try result.get()
    }
}
