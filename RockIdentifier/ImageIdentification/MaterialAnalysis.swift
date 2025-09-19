//
//  MaterialAnalysis.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//

import Foundation
import SwiftUI

struct MaterialAnalysis: Codable, Identifiable {
    let id = UUID()
    let name: String
    let type: String
    let color: String
    let texture: String
    let hardness: String
    let locationFound: String
    let description: String
    let properties: [String]
    
    enum CodingKeys: String, CodingKey {
        case name, type, color, texture, hardness, locationFound, description, properties
    }
}
