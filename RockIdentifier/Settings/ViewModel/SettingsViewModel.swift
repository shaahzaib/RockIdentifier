//
//  SettingsViewModel.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 09/09/2025.
//

import Foundation

class SettingsViewModel:ObservableObject{
    @Published var settingSections: [SettingsModel] = []
    
    init(){
        loadSettingsections()
    }
    
    private func loadSettingsections(){
        settingSections = [
        SettingsModel(image: "rateUs", title: "Rate Us"),
        SettingsModel(image: "shareApp", title: "Share App"),
        SettingsModel(image: "privacyPolicy", title: "Privacy Policy"),
        SettingsModel(image: "feedback", title: "Feedback"),
        SettingsModel(image: "support", title: "Customer Support")
        ]
    }
}
