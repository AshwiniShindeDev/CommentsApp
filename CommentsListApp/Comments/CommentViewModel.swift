//
//  CommentViewModel.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import SwiftUI
import Combine

@MainActor
final class CommentsViewModel: ObservableObject {

    @Published var searchText: String = ""

    private let allComments: [Comment]

    init(comments: [Comment]) {
        self.allComments = comments
    }

    var comments: [Comment] {
        guard !searchText.isEmpty else {
            return allComments
        }

        return allComments.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.email.localizedCaseInsensitiveContains(searchText)
        }
    }
}
