//
//  CommentsProvider.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import Foundation

final class CommentsProvider: CommentsProviderProtocol {
    
    private let service: CommentsServiceProtocol
    private var cache: [Comment]?
    
    init(service: CommentsServiceProtocol) {
        self.service = service
    }
    
    func loadComments() async throws -> [Comment] {
        if let cache { return cache }
        let comments = try await service.fetchComments()
        cache = comments
        return comments
    }
}
