//
//  Pagination.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 02/10/2023.
//

import Foundation

// MARK: - Pagination
struct Pagination: Encodable,Decodable,Hashable {
    let page, pages, count, perPage: Int?
    let sortBy, sortOrder: String?

    enum CodingKeys: String, CodingKey {
        case page, pages, count
        case perPage = "per_page"
        case sortBy = "sort_by"
        case sortOrder = "sort_order"
    }
}
