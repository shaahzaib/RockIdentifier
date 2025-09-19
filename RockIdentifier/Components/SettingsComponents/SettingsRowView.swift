//
//  SettingsRowView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 09/09/2025.
//

import SwiftUI

struct SettingsRowView: View {
   
    let section : SettingsModel
    
    var body: some View {
        HStack(spacing: 20){
            Image("\(section.image)")
                .resizable()
                .scaledToFit()
                .frame(width: 20,height: 20)
                .padding(10)
                .background(
                    LinearGradient(
                        gradient: Gradient(stops: [
                            .init(color: Color(red: 0.0, green: 208/255, blue: 201/255), location: 0.0761),
                            .init(color: Color(red: 0.0, green: 128/255, blue: 128/255), location: 0.8793)
                        ]),
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .clipShape(Circle())
                )
            
            Text("\(section.title)")
            
            Spacer()
            
            Image("expArrow")
                .resizable()
                .scaledToFit()
                .frame(width: 25,height: 25)
        }
        .padding()
        
    }
}

#Preview {
    SettingsRowView(section:SettingsModel(image: "rateUs", title: "Rate Us"))
        .preferredColorScheme(.dark)
        
}
