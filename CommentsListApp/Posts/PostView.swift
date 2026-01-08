//
//  PostView.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//
import SwiftUI

import SwiftUI

struct PostView: View {

    @StateObject private var viewModel: PostViewModel

    init() {
        let networkService = NetworkService()
        let commentsService = CommentsService(networkService: networkService)
        let provider = CommentsProvider(service: commentsService)

        _viewModel = StateObject(
            wrappedValue: PostViewModel(provider: provider)
        )
    }

    var body: some View {
        NavigationStack {
            content
                .navigationTitle("Posts")
                .task { await viewModel.load() }
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {

        case .idle, .loading:
            ProgressView("Loading...")

        case .failed(let message):
            VStack(spacing: 12) {
                Text(message)
                    .foregroundColor(.red)
                Button("Retry") {
                    Task { await viewModel.load() }
                }
            }

        case .loaded(let postIds):
            List(postIds, id: \.self) { postId in
                NavigationLink("Post \(postId)") {
                    CommentsView(
                        viewModel: CommentsViewModel(
                            comments: viewModel.allComments.filter {
                                $0.postId == postId
                            }
                        ),
                        postId: postId
                    )
                }
            }
        }
    }
}
