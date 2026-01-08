//
//  CommentsProvide.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import Foundation

protocol CommentsProviderProtocol {
    func loadComments() async throws -> [Comment]
}
