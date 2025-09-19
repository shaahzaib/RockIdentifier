//
//  MaterialAnalysisResultView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 19/09/2025.
//

import SwiftUI

struct MaterialAnalysisResultView: View {
    let analysis: MaterialAnalysis
    let mainImage: UIImage?
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                // MARK: - Header Image
                ZStack(alignment: .topTrailing) {
                    if let image = mainImage {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 220)
                            .clipShape(RoundedRectangle(cornerRadius: 16))
                            .shadow(radius: 4)
                    } else {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color.gray.opacity(0.2))
                            .frame(height: 220)
                            .overlay(
                                Image(systemName: "photo")
                                    .font(.largeTitle)
                                    .foregroundColor(.gray)
                            )
                    }
                    
                    // Share button
                    Button {
                        // Add share action
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Color.black.opacity(0.4))
                            .clipShape(Circle())
                            .padding()
                    }
                }
                
                // MARK: - Title & Quick Info
                VStack(alignment: .leading, spacing: 8) {
                    HStack {
                        Text(analysis.name)
                            .font(.title)
                            .fontWeight(.bold)
                        Spacer()
                        Button("Scan Again") {
                            // Scan action
                        }
                        .font(.subheadline)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.teal.opacity(0.2))
                        .clipShape(Capsule())
                    }
                    
                    InfoRow(title: "Type", value: analysis.type)
                    InfoRow(title: "Color", value: analysis.color)
                    InfoRow(title: "Texture", value: analysis.texture)
                    InfoRow(title: "Hardness", value: analysis.hardness)
                    InfoRow(title: "Location Found", value: analysis.locationFound)
                }
                .padding(.horizontal)
                
                // MARK: - More Images
                VStack(alignment: .leading, spacing: 8) {
                    Label("More Images", systemImage: "photo.on.rectangle.angled")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(0..<4) { index in
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(Color.gray.opacity(0.2))
                                    .frame(width: 120, height: 100)
                                    .overlay(
                                        Image(systemName: "photo")
                                            .foregroundColor(.gray)
                                    )
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                
                // MARK: - Description
                VStack(alignment: .leading, spacing: 8) {
                    Label("Description", systemImage: "doc.text")
                        .font(.headline)
                    
                    Text(analysis.description)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .lineLimit(nil)
                    
                    Button {
                        // Expand full description
                    } label: {
                        Text("Read More →")
                            .font(.subheadline)
                            .foregroundColor(.teal)
                            .fontWeight(.medium)
                    }
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .padding(.horizontal)
                
                // MARK: - Properties
                VStack(alignment: .leading, spacing: 8) {
                    Text("Properties")
                        .font(.headline)
                        .padding(.horizontal)
                    
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        ForEach(analysis.properties, id: \.self) { property in
                            HStack {
                                Image(systemName: "chevron.right")
                                    .foregroundColor(.teal)
                                Text(property)
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                Spacer()
                            }
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                        }
                    }
                    .padding(.horizontal)
                }
                
                // MARK: - Save Button
                Button {
                    // Save action
                } label: {
                    Text("Save")
                        .font(.headline)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.teal)
                        .cornerRadius(25)
                        .padding(.horizontal)
                }
            }
            .padding(.bottom, 30)
        }
    }
}

// MARK: - Info Row Component
struct InfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text("\(title):")
                .fontWeight(.semibold)
            Text(value)
                .foregroundColor(.secondary)
            Spacer()
        }
        .font(.subheadline)
    }
}

