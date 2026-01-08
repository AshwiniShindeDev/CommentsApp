//
//  PostEndpoint.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

import Foundation

enum CommentsEndpoint: Endpoint {
    case fetchComments

    var url: URL {
        switch self {
        case .fetchComments:
            return URL(string: "https://jsonplaceholder.typicode.com/comments")!
        }
    }
}
