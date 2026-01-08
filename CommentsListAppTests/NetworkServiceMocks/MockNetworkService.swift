//
//  Untitled.swift
//  CommentsListApp
//
//  Created by Ashwini Shinde on 08/01/26.
//

@testable import CommentsListApp
import Foundation

final class MockNetworkService: NetworkServiceProtocol {

    var result: Any?

    func request<T>(_ endpoint: Endpoint) async throws -> T where T : Decodable {
        guard let value = result as? T else {
            throw URLError(.cannotDecodeContentData)
        }
        return value
    }
}
