//
//  BlogViewModel.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 08/09/2025.
//

import Foundation
import Combine

protocol BlogProtocol{
    var blogs:[Blog]  { get }
    func loadBlog()
}

final class BlogViewModel:ObservableObject,BlogProtocol{
    @Published private(set)  var blogs: [Blog] = []
    @Published var isChildView: Bool = false
    init(){
        loadBlog()
    }
    
    func loadBlog() {
        blogs = [
            Blog(name: "Unearthing the Stories Stones Tell", image: "exp1", description: "Every stone holds a secret—etched by time, shaped by earth, and carried through the ages. This journey invites you to explore the hidden narratives locked within the textures, colors, and compositions of rocks and minerals. From ancient lava flows to glacial deposits, discover how geology reveals the history of our planet, one stone at a time. Whether you're a curious beginner or a seasoned rockhound, let each stone you encounter become a storyteller, guiding you through Earth's deep past."),

            Blog(name: "Rock Solid Facts: Understanding Earth's Building Blocks",
                image: "exp2",
                description: "Minerals form the consistent ingredients of Earth's grand recipe. Just as flour, sugar, and salt combine to bake different treats, minerals—like quartz, feldspar, and mica—form distinct rocks through their unique blends and processes. Even though rocks like granite or sandstone may look alike in their class, each one carries geological clues to its origin, composition, and the forces that shaped it."),

            Blog(name: "Metaphoric Marvels: Nature's Transformations",
                image: "exp3",
                description: "Some rocks don’t just exist—they transform. Metamorphic rocks arise when preexisting ones are altered under high heat and pressure, yet remain solid. This geological metamorphosis over millions of years recrystallizes minerals and textures, creating rock like slate, marble, or gneiss. These resilient stones carry the story of Earth's deep transformations."),

            Blog(name: "From Sediment to Rock: The Life of a Rock",
                image: "exp4",
                description: "Sedimentary rock is Earth’s history book—written in layers. Formed from weathered fragments of older rocks, organic remains, or mineral deposits, sedimentary rocks are compacted and cemented over time into formations like sandstone, shale, or limestone. These layers preserve ancient environments, fossils, and clues to past climates and ecosystems."),

            Blog(name: "Inside the Earth: The Science of Rock & Minerals",
                image: "exp5",
                description: "A rock’s soul lies in its mineral makeup—and how it’s transformed deep underground. Igneous rocks form when molten magma or lava cools and crystallizes, either under Earth’s surface or after volcanic eruptions. Their mineral chemistry and textures—whether coarse or glassy—reveal details about the conditions and cooling rates they experienced, offering insight into the planet’s hidden geology."),

            Blog(name: "Spot That Rock: A Beginner's Guide to Rock ID",
                image: "exp6",
                description: "Learning to identify rocks begins with looking—and asking: What minerals does it contain? What’s its texture—grainy, layered, glassy? How dense is it, and does it react to acid or break along flat surfaces? Deciphering these clues—mineral content, hardness, luster, cleavage—will let you recognize common rock types and understand the science beneath each stone.")
            ]
    }
}
