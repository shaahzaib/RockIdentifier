//
//  BlogsPageView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 05/09/2025.
//

import SwiftUI

struct BlogsPageView: View {
    @Environment(\.presentationMode) var mode
    @StateObject var vm = BlogViewModel()
    @State var searchText: String = ""
    var body: some View {
        NavigationView {
            ScrollView{
                VStack{
                    
                    SearchBarView(searchText: $searchText)
                    
                    //MARK: Blogs
                    LazyVGrid(columns: [GridItem(.flexible()),GridItem(.flexible())],
                              content:{
                        ForEach(vm.blogs){ blog in
                            NavigationLink {
                                BlogDetailsView(blog: blog)
                                    .onAppear {
                                        vm.isChildView = true
                                    }
                            } label: {
                                BlogView(blog: blog)
                            }
                            .foregroundStyle(Color.white)
                            .fontWeight(.semibold)

                        }
                    })
                }
                .padding()
            }

            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Explore")
                        .font(.system(size: 22, weight: .semibold))
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Button {
                        mode.wrappedValue.dismiss()
                    } label: {
                        Image(systemName: "chevron.left.circle")
                            .font(.system(size: 30))
                            .foregroundStyle(.white)
                    }
                }
            }
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

#Preview {
    BlogsPageView()
        .environmentObject(BlogViewModel())
        .preferredColorScheme(.dark)
}


