//
//  Router.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 11/09/2025.
//

import Foundation
import SwiftUI

final class Router:ObservableObject{
    @Published var navPath = NavigationPath()
    
    enum AuthFlow:Hashable,Decodable{
        
        case HomeScreen
        case BlogCollectionScreen
        case BlogDetailsScreen
    
    }
    
    
    func navigate(to destination:AuthFlow){
        
        navPath.append(destination)
        
    }
    
    func navigateBack(to destination:AuthFlow){
        navPath.removeLast()
    }
    
    func navigateToRoot(){
        
        navPath.removeLast(navPath.count)
    }
}

extension Router {
    @ViewBuilder
    func destination(for flow:AuthFlow)-> some View{
        switch flow{
        case .HomeScreen : HomeView()
        case .BlogCollectionScreen : BlogsPageView()
        case .BlogDetailsScreen : BlogDetailsView(blog: Blog(name: "Unearthing the Stories Stones Tell", image: "exp1", description: "Every stone holds a secret—etched by time, shaped by earth, and carried through the ages. This journey invites you to explore the hidden narratives locked within the textures, colors, and compositions of rocks and minerals. From ancient lava flows to glacial deposits, discover how geology reveals the history of our planet, one stone at a time. Whether you're a curious beginner or a seasoned rockhound, let each stone you encounter become a storyteller, guiding you through Earth's deep past."))
            
        }
    }
    
}
