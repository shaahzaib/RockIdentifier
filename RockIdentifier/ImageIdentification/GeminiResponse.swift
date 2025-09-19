//
//  GeminiResponse.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//

import Foundation
import SwiftUI

struct GeminiResponse: Codable {
    let candidates: [Candidate]?
    let error: GeminiErrorResponse?
}

struct Candidate: Codable {
    let content: Content
}

struct Content: Codable {
    let parts: [Part]
}

struct Part: Codable {
    let text: String?
}

struct GeminiErrorResponse: Codable {
    let code: Int?
    let message: String?
    let status: String?
}
