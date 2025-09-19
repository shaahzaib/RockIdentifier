//
//  BlogViewModel.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 07/09/2025.
//

import Foundation
import SwiftUI
import Combine

class BlogDetailsViewModel: ObservableObject{
    @Published var sections: [BlogDetailSection] = []
       
       init() {
           loadSections()
       }
       
       private func loadSections() {
           sections = [
            BlogDetailSection(title: "Scientific Significance",
                           description: "Geology: Rocks tell us about Earth's formation, plate tectonics, volcanic activity, and erosion. For example, sedimentary layers reveal ancient climates and ecosystems. \n Mineralogy: The composition and structure of stones reveal conditions under which they were formed, such as pressure, temperature, and chemical environments.\n Paleontology: Fossils preserved in stone provide snapshots of life forms from millions of years ago.",
                        IconName: "magnifyingGlass"),
            BlogDetailSection(title: "Cultural and Historical",
                           description: "Archaeology: Stones have been used in tools, art, and structures. Petroglyphs, monuments, and burial markers often tell stories of early civilizations.\n Architecture: Historic buildings made of local stones can reflect trade, technological advancement, and aesthetic values of past societies.",
                           IconName: "vase"),
            BlogDetailSection(title: "Environmental Insight",
                           description: "Climate Records: Rocks like ice core deposits or tree rings in petrified wood offer insight into past climate changes.\n Soil & Erosion Patterns: Changes in rock layers or weathered stones help scientists track environmental changes over centuries.",
                           IconName: "earth"),
            BlogDetailSection(title: "Symbolism & Mythology",
                           description: "Many cultures attach symbolic meanings to stones—protection, healing, or connection to the spiritual world. Stories passed down often explain the origin of unique geological features.",
                           IconName: "diamond")
           ]
       }
}
