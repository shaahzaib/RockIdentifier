//
//  GeminiApiService.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//


import Foundation
import UIKit

class GeminiAPIService {
    private let apiKey: String
    private let baseURL = "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent"
    
    init(apiKey: String) {
        self.apiKey = apiKey
        print(" Service initialized with key: \(apiKey.prefix(8))...")
    }
    
    func analyzeMaterial(_ image: UIImage) async throws -> MaterialAnalysis {
        print(" Processing image...")
        
        guard let imageData = image.jpegData(compressionQuality: 0.7) else {
            throw AppError.imageConversionFailed
        }
        
        let base64Image = imageData.base64EncodedString()
        print(" Image converted to base64: \(base64Image.prefix(20))...")
        
        let structuredPrompt = """
        Analyze this material sample and provide ONLY the following information in JSON format:
        {
          "name": "common name",
          "type": "material type",
          "color": "colors",
          "texture": "texture description",
          "hardness": "hardness level",
          "locationFound": "typical locations",
          "description": "brief description",
          "properties": ["property1", "property2"]
        }
        Do not wrap the JSON in markdown fences (no ```json or ```).
        """
        
        let requestBody: [String: Any] = [
            "contents": [
                "parts": [
                    ["text": structuredPrompt],
                    [
                        "inline_data": [
                            "mime_type": "image/jpeg",
                            "data": base64Image
                        ]
                    ]
                ]
            ]
        ]
        
        guard let url = URL(string: "\(baseURL)?key=\(apiKey)") else {
            throw AppError.invalidURL
        }
        
        print(" Request URL: \(url.absoluteString)")
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.timeoutInterval = 30
        
        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: requestBody, options: [])
        } catch {
            throw error
        }
        
        do {
            print(" Sending request...")
            let (data, response) = try await URLSession.shared.data(for: request)
            
            guard let httpResponse = response as? HTTPURLResponse else {
                throw AppError.invalidResponse
            }
            
            print(" HTTP Status: \(httpResponse.statusCode)")
            
            if httpResponse.statusCode == 400 || httpResponse.statusCode == 401 || httpResponse.statusCode == 403 {
                if let responseString = String(data: data, encoding: .utf8) {
                    print(" API Error Response: \(responseString)")
                }
                throw AppError.invalidAPIKey
            }
            
            guard (200...299).contains(httpResponse.statusCode) else {
                throw AppError.serverError(statusCode: httpResponse.statusCode)
            }
            
            if let responseString = String(data: data, encoding: .utf8) {
                print(" Raw response: \(responseString.prefix(500))...")
            }
            
            let geminiResponse = try JSONDecoder().decode(GeminiResponse.self, from: data)
            
            if let text = geminiResponse.candidates?.first?.content.parts.first?.text {
                print(" Response text: \(text.prefix(200))...")
                
                if let jsonData = extractJSON(from: text) {
                    return try JSONDecoder().decode(MaterialAnalysis.self, from: jsonData)
                } else {
                    throw AppError.parsingError
                }
            } else {
                throw AppError.noResponse
            }
            
        } catch let error as AppError {
            throw error
        } catch {
            print(" Network error: \(error.localizedDescription)")
            throw AppError.networkError(error.localizedDescription)
        }
    }
    
    // Cleans response text and extracts JSON object
    private func extractJSON(from text: String) -> Data? {
        // Step 1: Remove markdown fences if present
        let cleaned = text
            .replacingOccurrences(of: "```json", with: "")
            .replacingOccurrences(of: "```", with: "")
            .trimmingCharacters(in: .whitespacesAndNewlines)
        
        // Step 2: Extract the JSON object only
        if let range = cleaned.range(of: "\\{[\\s\\S]*\\}", options: .regularExpression) {
            let jsonString = String(cleaned[range])
            print(" Cleaned JSON string: \(jsonString)")
            return jsonString.data(using: .utf8)
        } else {
            print(" Could not find JSON object in response")
        }
        
        return nil
    }
}


// to handle api key
class APIKeyManager {
    static let shared = APIKeyManager()
    
    private init() {}
    
    var apiKey: String {
        let actualKey = "AIzaSyAkCsqmGm4wQKPh8NOHcaeTFyUFsuh3KgE"
        print(" Actual API Key: \(actualKey)")
        print(" Key length: \(actualKey.count) characters")
        print(" Key starts with 'AIza': \(actualKey.hasPrefix("AIza"))")
        return actualKey
    }
    
    func validateAPIKey(_ key: String) -> Bool {
        print(" Validating key: \(key.prefix(10))...")
        print(" Key length: \(key.count)")
        print(" Starts with AIza: \(key.hasPrefix("AIza"))")
        
        // Relax the validation for testing
        let isValid = key.count > 20 && key.hasPrefix("AIza")
        print(" Validation result: \(isValid)")
        return isValid
    }
    
    func hasValidAPIKey() -> Bool {
        let key = apiKey
        return validateAPIKey(key)
    }
}
