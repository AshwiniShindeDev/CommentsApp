//
//  ServiceProtocol.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 07/01/26.
//

import Foundation

protocol NetworkServiceProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint) async throws -> T
}
