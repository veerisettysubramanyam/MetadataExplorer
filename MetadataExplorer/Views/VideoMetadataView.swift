//
//  VideoMetadataView.swift
//  MetadataExplorer
//
//  Created by veerisetty subramanyam on 11/01/26.
//

import Foundation
import SwiftUI

struct VideoMetadataView: View {
    
    let metadata: VideoMetadata
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(metadata.title).font(.headline)
            Text("By \(metadata.author)").font(.subheadline).foregroundColor(.secondary)
            Text("Views: \(metadata.viewCount)")
            Text("Duration: \(metadata.duration) seconds").font(.caption)
        }.padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}
