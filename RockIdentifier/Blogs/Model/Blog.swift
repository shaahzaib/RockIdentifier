//
//  Blog.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 05/09/2025.
//

import Foundation
import SwiftUI

struct Blog:Identifiable{
    let id: UUID = .init()
    let name: String
    let image: String
    let description: String
}
