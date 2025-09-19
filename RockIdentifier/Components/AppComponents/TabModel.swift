//
//  TabModel.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 09/09/2025.
//

import Foundation
import SwiftUI

enum TabModel:String, CaseIterable{
    case home = "home"
    case history = "history"
    case settings = "settings"
    
    var title: String{
        switch self{
        case .home : "Home"
        case .history : "History"
        case .settings : "Settings"
        }
    }
}
