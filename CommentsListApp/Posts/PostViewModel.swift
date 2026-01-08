//
//  PostViewModel.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import SwiftUI
import Combine

@MainActor
final class PostViewModel: ObservableObject {

    enum State: Equatable {
        case idle
        case loading
        case loaded([Int])
        case failed(String)
    }

    @Published private(set) var state: State = .idle
    private(set) var allComments: [Comment] = []

    private let provider: CommentsProviderProtocol

    init(provider: CommentsProviderProtocol) {
        self.provider = provider
    }

    func load() async {
        state = .loading

        do {
            let comments = try await provider.loadComments()
            allComments = comments

            let postIds = Array(Set(comments.map { $0.postId })).sorted()
            state = .loaded(postIds)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
