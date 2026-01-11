//
//  MetadataService.swift
//  MetadataExplorer
//
//  Created by veerisetty subramanyam on 11/01/26.
//

import Foundation

class MetadataService  {
    
    
    func fetchMetadata(videoId:String) async throws  -> VideoMetadata {
        
        let url = URL(string: "https://www.youtube.com/youtubei/v1/player?key=FAKE_KEY")!
        
        var request = URLRequest(url: url)
                request.httpMethod = "POST"
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")

                let body: [String: Any] = [
                    "videoId": videoId,
                    "context": [
                        "client": [
                            "clientName": "WEB",
                            "clientVersion": "2.20240101.00.00"
                        ]
                    ]
                ]
        
        request.httpBody = try JSONSerialization.data(withJSONObject: body)
        
        let (data,_) = try await URLSession.shared.data(for: request)
        
        return try JSONDecoder().decode(VideoMetadata.self, from: data)
    }
}
