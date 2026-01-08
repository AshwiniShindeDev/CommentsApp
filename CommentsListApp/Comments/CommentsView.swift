//
//  CommentsView.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import SwiftUI

struct CommentsView: View {

    @ObservedObject var viewModel: CommentsViewModel
    let postId: Int

    var body: some View {
        List(viewModel.comments) { comment in
            VStack(alignment: .leading, spacing: 8) {
                Text(comment.name)
                    .font(.headline)

                Text(comment.email)
                    .foregroundColor(comment.isSpam ? .red : .primary)

                Text(comment.body)
            }
            .padding(.vertical, 6)
        }
        .navigationTitle("Post \(postId)")
        .searchable(
            text: $viewModel.searchText,
            prompt: "Search by name or email"
        )
    }
}
