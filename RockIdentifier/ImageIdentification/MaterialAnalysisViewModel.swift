//
//  MaterialAnalysisViewModel.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//
import SwiftUI
import UIKit

@MainActor
class MaterialAnalysisViewModel: ObservableObject {
    @Published var materialAnalysis: MaterialAnalysis?
    @Published var isLoading: Bool = false
    @Published var errorMessage: String = ""
    @Published var showError: Bool = false
    @Published var selectedImage: UIImage?
    
    private let geminiService: GeminiAPIService
    
    init() {
        
        let apiKey = "AIzaSyAkCsqmGm4wQKPh8NOHcaeTFyUFsuh3KgE"
        print("Initializing with key: \(apiKey.prefix(10))...")
        self.geminiService = GeminiAPIService(apiKey: apiKey)
    }
    
    func analyzeMaterial() async {
        guard let image = selectedImage else {
            showError(message: "Please select an image first")
            return
        }
        
        isLoading = true
        errorMessage = ""
        materialAnalysis = nil
        
        do {
            print("Starting analysis...")
            materialAnalysis = try await geminiService.analyzeMaterial(image)
            print("Analysis completed successfully")
        } catch {
            print("Analysis failed: \(error.localizedDescription)")
            showError(message: error.localizedDescription)
        }
        
        isLoading = false
    }
    
    func setImage(_ image: UIImage) {
        selectedImage = image
        materialAnalysis = nil
        errorMessage = ""
    }
    
    func clearAnalysis() {
        selectedImage = nil
        materialAnalysis = nil
        errorMessage = ""
    }
    
    private func showError(message: String) {
        errorMessage = message
        showError = true
    }
}
