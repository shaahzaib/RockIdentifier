//
//  AppError.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//

import Foundation

enum AppError: Error, LocalizedError {
    case missingAPIKey
    case invalidAPIKey
    case imageConversionFailed
    case invalidURL
    case serverError(statusCode: Int)
    case noData
    case noResponse
    case parsingError
    case cameraUnavailable
    case photoLibraryUnavailable
    case networkError(String)
    case apiError(message: String)
    case invalidResponse
    case unknownError
    
    var errorDescription: String? {
        switch self {
        case .missingAPIKey:
            return "API key is missing. Please set your Gemini API key."
        case .invalidAPIKey:
            return "The API key is invalid or expired. Please check Google AI Studio."
        case .imageConversionFailed:
            return "Failed to process the image."
        case .invalidURL:
            return "Invalid API endpoint."
        case .serverError(let statusCode):
            return "Server error (Status: \(statusCode))."
        case .noData:
            return "No data received from server."
        case .noResponse:
            return "No response from AI service."
        case .parsingError:
            return "Failed to parse response."
        case .cameraUnavailable:
            return "Camera not available."
        case .photoLibraryUnavailable:
            return "Photo library access denied."
        case .networkError(let message):
            return "Network error: \(message)"
        case .apiError(let message):
            return "API Error: \(message)"
        case .invalidResponse:
            return "Invalid server response."
        case .unknownError:
            return "An unknown error occurred."
        }
    }
}
