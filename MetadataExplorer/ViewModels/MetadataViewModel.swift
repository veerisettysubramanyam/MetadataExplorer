//
//  MetadataViewModel.swift
//  MetadataExplorer
//
//  Created by veerisetty subramanyam on 11/01/26.
//

import Foundation

@MainActor
class MetadataViewModel : ObservableObject {
    @Published var errorMessage : String?
    @Published var isLoading : Bool = false
    @Published var metadata : VideoMetadata?
    
    private let service = MetadataService()
    
    func loadMetadata(videoId: String) async {
        guard !videoId.isEmpty else {
            errorMessage = "Video ID cannot be empty"
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        do {
            metadata = try await service.fetchMetadata(videoId:videoId)
            
        } catch {
            errorMessage = error.localizedDescription
            metadata = nil
        }
        isLoading = false
    }
}
