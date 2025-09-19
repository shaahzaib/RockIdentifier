//
//  RockIdentifierApp.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 04/09/2025.
//

import SwiftUI

@main
struct RockIdentifierApp: App {
    @StateObject private var viewModel = BlogViewModel()
    @ObservedObject var router = Router()
    var body: some Scene {
        WindowGroup {
            NavigationStack(path: $router.navPath) {
                ContentView()
                    .environmentObject(viewModel)
                    .environmentObject(router)
                    .navigationDestination(for: Router.AuthFlow.self) { destination in
                        router.destination(for: destination)
                    }
                    .preferredColorScheme(.dark)
            }
        }
    }
}
