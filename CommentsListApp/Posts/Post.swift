//
//  PostModel.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//
import Foundation

struct Comment : Identifiable, Codable, Equatable {
    let postId: Int
        let id: Int
        let name: String
        let email: String
        let body: String

        var isSpam: Bool {
            email.lowercased().hasSuffix(".biz")
        }
}
