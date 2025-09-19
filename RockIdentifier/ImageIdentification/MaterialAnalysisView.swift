//
//  MaterialAnalysisView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//

import SwiftUI

struct MaterialAnalysisView: View {
    @StateObject private var viewModel = MaterialAnalysisViewModel()
    @State private var showImagePicker = false
    @State private var showCamera = false
    @State private var sourceType: UIImagePickerController.SourceType = .photoLibrary
    @State private var showResult = false
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Image selection section
                    imageSelectionSection
                    
                    // Analysis button
                    analysisButtonSection
                    
                    // Results display
                    NavigationLink(
                        destination: Group {
                            if let analysis = viewModel.materialAnalysis {
                                MaterialAnalysisResultView(
                                    analysis: analysis,
                                    mainImage: viewModel.selectedImage
                                )
                            } else {
                                EmptyView()
                            }
                        },
                        isActive: $showResult
                    ) {
                        EmptyView()
                    }
                    .hidden()



                    
                    Spacer()
                }
                .padding()
            }
            .navigationTitle("Material Analysis")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    if viewModel.selectedImage != nil {
                        Button("Clear") {
                            viewModel.clearAnalysis()
                        }
                        .foregroundStyle(.white)
                    }
                }
            }
            .sheet(isPresented: $showImagePicker) {
                ImagePickerView(sourceType: sourceType) { image in
                    viewModel.setImage(image)
                }
            }
            .sheet(isPresented: $showCamera) {
                CameraView { image in
                    viewModel.setImage(image)
                }
            }
            .alert("Error", isPresented: $viewModel.showError) {
                Button("OK", role: .cancel) { }
            } message: {
                Text(viewModel.errorMessage)
            }
        }
    }
    
    private var imageSelectionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Select Image")
                .font(.headline)
                .foregroundColor(.secondary)
            
            if let image = viewModel.selectedImage {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 200)
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.gray.opacity(0.3), lineWidth: 1)
                    )
            } else {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.gray.opacity(0.1))
                        .frame(height: 150)
                    
                    VStack {
                        Image(systemName: "photo.on.rectangle")
                            .font(.title)
                            .foregroundColor(.gray)
                        Text("No image selected")
                            .foregroundColor(.gray)
                    }
                }
            }
            
            HStack(spacing: 16) {
                Button {
                    sourceType = .photoLibrary
                    showImagePicker = true
                } label: {
                    Label("Photo Library", systemImage: "photo.on.rectangle")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                
                Button {
                    showCamera = true
                } label: {
                    Label("Camera", systemImage: "camera")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
            }
        }
    }
    
    private var analysisButtonSection: some View {
        Button {
            Task {
                await viewModel.analyzeMaterial()
                if viewModel.materialAnalysis != nil {
                    DispatchQueue.main.async {
                        showResult = true
                    }
                }
            }
        } label: {
            if viewModel.isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                    .frame(maxWidth: .infinity)
            } else {
                Text("Analyze Material")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
            }
        }
        .buttonStyle(.borderedProminent)
        .disabled(viewModel.selectedImage == nil || viewModel.isLoading)
    }

}

// MARK: - Analysis Card Component
struct MaterialAnalysisCard: View {
    let analysis: MaterialAnalysis
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Analysis Results")
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            // Grid layout for properties
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                AnalysisRow(title: "Name", value: analysis.name)
                AnalysisRow(title: "Type", value: analysis.type)
                AnalysisRow(title: "Color", value: analysis.color)
                AnalysisRow(title: "Texture", value: analysis.texture)
                AnalysisRow(title: "Hardness", value: analysis.hardness)
                AnalysisRow(title: "Location", value: analysis.locationFound)
            }
            
            // Description
            VStack(alignment: .leading, spacing: 8) {
                Text("Description")
                    .font(.headline)
                Text(analysis.description)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
            
            // Properties list
            VStack(alignment: .leading, spacing: 8) {
                Text("Properties")
                    .font(.headline)
                
                ForEach(analysis.properties, id: \.self) { property in
                    HStack {
                        Image(systemName: "circle.fill")
                            .font(.system(size: 6))
                            .foregroundColor(.blue)
                        Text(property)
                            .font(.body)
                    }
                }
            }
        }
        .padding()
        .background(Color.gray.opacity(0.1))
        .cornerRadius(12)
    }
}

struct AnalysisRow: View {
    let title: String
    let value: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.black)
                .textCase(.uppercase)
            
            Text(value)
                .font(.body)
                .fontWeight(.medium)
                .foregroundColor(.black)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(8)
        .background(Color.white)
        .cornerRadius(8)
        .shadow(color: .black.opacity(0.05), radius: 2, x: 0, y: 1)
    }
}
