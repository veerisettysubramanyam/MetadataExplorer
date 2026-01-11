//
//  VideoSearchView.swift
//  MetadataExplorer
//
//  Created by veerisetty subramanyam on 11/01/26.
//

import Foundation
import SwiftUI

struct VideoSearchView : View {
    
    @State private var videoId : String = ""
    
    @StateObject private var viewModel = MetadataViewModel()
    
    var body : some View {
        NavigationStack {
            VStack(spacing: 16) {
                TextField("Enter VideoId",text: $videoId).textFieldStyle(.roundedBorder).autocapitalization(.none)
                Button("Search") {
                    Task {
                        await viewModel.loadMetadata(videoId: videoId)
                    }
                }
                .buttonStyle(.borderedProminent)
                
                if viewModel.isLoading {
                    ProgressView()
                }
                
                if let error = viewModel.errorMessage {
                    Text(error).foregroundColor(.red)
                }
                
                if let metadata = viewModel.metadata {
                    VideoMetadataView(metadata: metadata)
                }
                Spacer()
                
                
                
            }
        }
        .padding()
        .navigationTitle("Video Metadata")
    }
    
}
