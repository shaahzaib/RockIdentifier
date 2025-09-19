//
//  SearchBarView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 04/09/2025.
//

import SwiftUI

struct SearchBarView: View {
    @Binding var searchText : String
    var body: some View {
        HStack{
            Image(systemName: "magnifyingglass")
            
            TextField("Search...", text: $searchText)
                .tint(.white)
                .disableAutocorrection(true)
        }
        .font(.headline)
        .frame(maxWidth: .infinity)
        .frame(height: 20)
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 40)
                .fill(Color.white.opacity(0.1) )
        )
        .padding()
        .onAppear{
            searchText = ""
        }
    }
}

#Preview {
    SearchBarView(searchText: .constant(""))
}
