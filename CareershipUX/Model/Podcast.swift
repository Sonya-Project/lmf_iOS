//
//  Podcast.swift
//  CareershipUX
//
//  Created by Murtaza Mehmood on 18/10/2023.
//

import Foundation

struct Podcast: Codable, Identifiable, Hashable {
    var id: Int?
    var title: String?
    var description: String?
    var image: String?
    var video: String?
    var duration: String?
    var status: String?
}
