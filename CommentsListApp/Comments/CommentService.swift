//
//  CommentService.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import Foundation

final class CommentsService: CommentsServiceProtocol {

    private let networkService: NetworkServiceProtocol

    init(networkService: NetworkServiceProtocol = NetworkService()) {
        self.networkService = networkService
    }

    func fetchComments() async throws -> [Comment] {
        try await networkService.request(CommentsEndpoint.fetchComments)
    }
}
