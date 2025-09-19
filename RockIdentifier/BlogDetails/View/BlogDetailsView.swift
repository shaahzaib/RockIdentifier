//
//  BlogDetailsView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 07/09/2025.
//

import SwiftUI

struct BlogDetailsView: View {
    
    let blog: Blog
    @Environment(\.presentationMode) var mode
    @EnvironmentObject var Blogvm : BlogViewModel
    @StateObject var vm = BlogDetailsViewModel()
    
    var body: some View {
        NavigationView{
            ScrollView{
                VStack{
                    // headerSection
                    ZStack(alignment: .topLeading) {
                        Image(blog.image) // your header image asset
                            .resizable()
                            .frame(width:400,height: 300)
                            .scaledToFill()
                            .cornerRadius(40)
                       
                        VStack(alignment: .leading){
                            Spacer()
                            
                            Text(blog.name)
                                .font(.system(size: 30))
                                .frame(width: 300)
                        }
                        .offset(y:-20)
                        .padding()
                    }
                    .offset(y: -70)
                    
                    
                    //blogDescription
                    Text(blog.description)
                        .padding(.horizontal,12)
                        .padding(.leading,8)
                        .offset(y:-50)
                    
                    VStack(spacing: 16) {
                        ForEach(vm.sections) { section in
                            SectionCard(section: section)
                        }
                    }
                    .padding(.horizontal)
                    .offset(y:-30)
                    
                }
                
            }.toolbar {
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
        .toolbar(.hidden,for:.navigationBar)
        
    }
}

#Preview {
    BlogDetailsView(blog: Blog(name: "Uneathing the Stories Stone Tell", image: "exp1", description: "Every stone holds a secret—etched by time, shaped by earth, and carried through the ages. This journey invites you to explore the hidden narratives locked within the textures, colors, and compositions of rocks and minerals. From ancient lava flows to glacial deposits, discover how geology reveals the history of our planet, one stone at a time. Whether you're a curious beginner or a seasoned rockhound, let each stone you encounter become a storyteller, guiding you through Earth's deep past."))
        .environmentObject(BlogViewModel())
        .preferredColorScheme(.dark)
}


