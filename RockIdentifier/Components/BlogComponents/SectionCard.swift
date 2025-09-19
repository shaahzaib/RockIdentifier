//
//  SectionCard.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 07/09/2025.
//

import SwiftUI

struct SectionCard: View {
    let section: BlogDetailSection
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 20) {
                Image(section.IconName)
                    .resizable()
                    .frame(width: 20,height: 20)
                    .background{
                        Circle()
                            .fill(Color.accentColor)
                            .frame(width: 30,height: 30)
                        
                    }
                
                Text(section.title)
                    .font(.headline)
            }
            Text(section.description)
                .font(.subheadline)
                .foregroundColor(.white)
        }
        .padding()
        .frame(width: 380)
        .background(Color(.secondarySystemBackground))
        .cornerRadius(12)
        
    }
}

#Preview {
    SectionCard(section: BlogDetailSection(title: "Scientific Significance",
                                           description: "Geology: Rocks tell us about Earth's formation, plate tectonics, volcanic activity, and erosion. For example, sedimentary layers reveal ancient climates and ecosystems. \n Mineralogy: The composition and structure of stones reveal conditions under which they were formed, such as pressure, temperature, and chemical environments.\n Paleontology: Fossils preserved in stone provide snapshots of life forms from millions of years ago.",
                                           IconName: "magnifyingGlass"))
}
