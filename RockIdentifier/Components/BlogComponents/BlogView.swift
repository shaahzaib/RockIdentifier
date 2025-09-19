//
//  BlogView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 05/09/2025.
//

import SwiftUI

struct BlogView: View {
    var blog:Blog
    var body: some View {
        VStack {
            
            ZStack {
                Image(blog.image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 180,height: 180)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
                VStack(alignment: .leading, content: {
                    Spacer()
                    
                    HStack(spacing: 5){
                        Text(blog.name)
                            .font(.system(size: 14))
                            .frame(width: 112)
                        
                        Spacer()
                        
                        
                        //purchase button
                        Button {
                            
                        } label: {
                            Image("expArrow")
                                .resizable()
                                .frame(width: 20,height: 20)
                        }
                        
                        
                    }.padding()
                        .foregroundStyle(.white)
                })
                
            }.padding(.horizontal)
                .frame(width: 150, height: 150)
        }.padding()
    }
}

#Preview {
    BlogView(blog: Blog(name: "Uneathing the stories stone tell", image: "exp1", description: "Every stone holds a secret—etched by time, shaped by earth, and carried through the ages. This journey invites you to explore the hidden narratives locked within the textures, colors, and compositions of rocks and minerals. From ancient lava flows to glacial deposits, discover how geology reveals the history of our planet, one stone at a time. Whether you're a curious beginner or a seasoned rockhound, let each stone you encounter become a storyteller, guiding you through Earth's deep past."))
}
