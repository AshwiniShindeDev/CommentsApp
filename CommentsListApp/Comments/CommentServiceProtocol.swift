//
//  CommentServiceProtocol.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

import Foundation

protocol CommentsServiceProtocol {
    func fetchComments() async throws -> [Comment]
}
