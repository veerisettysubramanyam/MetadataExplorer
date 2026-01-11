//
//  VideoMetadata.swift
//  MetadataExplorer
//
//  Created by veerisetty subramanyam on 11/01/26.
//

import Foundation

struct VideoMetadata: Decodable {

    let title: String
    let author: String
    let viewCount: String
    let duration: String
    let thumbnailURL: String

    // MARK: - Root Keys
    enum CodingKeys: String, CodingKey {
        case videoDetails
    }

    // MARK: - videoDetails keys
    enum VideoDetailsKeys: String, CodingKey {
        case title
        case author
        case viewCount
        case lengthSeconds
        case thumbnail
    }

    // MARK: - thumbnail keys
    enum ThumbnailKeys: String, CodingKey {
        case thumbnails
    }

    // MARK: - Thumbnail object
    struct Thumbnail: Decodable {
        let url: String
        let width: Int
        let height: Int
    }

    // MARK: - Custom Decoder
    init(from decoder: Decoder) throws {

        // Root
        let root = try decoder.container(keyedBy: CodingKeys.self)

        // videoDetails
        let details = try root.nestedContainer(
            keyedBy: VideoDetailsKeys.self,
            forKey: .videoDetails
        )

        // Simple values
        title = try details.decode(String.self, forKey: .title)
        author = try details.decode(String.self, forKey: .author)
        viewCount = try details.decode(String.self, forKey: .viewCount)
        duration = try details.decode(String.self, forKey: .lengthSeconds)

        // Thumbnails
        let thumbnailContainer = try details.nestedContainer(
            keyedBy: ThumbnailKeys.self,
            forKey: .thumbnail
        )

        let thumbnails = try thumbnailContainer.decode(
            [Thumbnail].self,
            forKey: .thumbnails
        )

        thumbnailURL = thumbnails.last?.url ?? ""
    }
}

