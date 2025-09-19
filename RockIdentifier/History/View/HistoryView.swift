//
//  BlogsPageView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 05/09/2025.
//

import SwiftUI

struct HistoryView: View {
    @Environment(\.presentationMode) var mode
    @State var searchText: String = ""
    var body: some View {
        NavigationView {
            ScrollView{
                VStack{
                    
                    SearchBarView(searchText: $searchText)
                    
                    Spacer(minLength: .maximum(0, 100))
                    Notfound
                    
                                   
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("History")
                        .font(.system(size: 22, weight: .semibold))
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    HistoryView()
}


extension HistoryView{
    
    private var Notfound:some View{
        VStack {
            Image("notFound")
                .resizable()
                .scaledToFit()
                .frame(width: 200,height: 200)
            
            Text("Not Found")
                .font(.title2)
                .fontWeight(.semibold)
        }
    }
}
