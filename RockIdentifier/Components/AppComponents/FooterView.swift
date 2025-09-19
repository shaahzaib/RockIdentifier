//
//  FooterView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 05/09/2025.
//

import SwiftUI

struct FooterView: View {
    @Binding var activeTab: TabModel
    var body: some View {
        HStack{
            HStack{
                HStack(spacing:25){
                    ForEach(TabModel.allCases,id: \.rawValue){tab in
                        Button {
                            activeTab = tab
                            }
                         label: {
                            Image("\(tab.rawValue)")
                                .resizable()
                                .frame(width: 35, height: 35)
                                .font(.system(size: 30))
                             if activeTab == tab{
                                 Text(tab.title)
                                     .font(.system(size: 16))
                             }
                        }
                        .foregroundStyle(Color.white)
                        .background{
                            RoundedRectangle(cornerRadius: 60)
                                .frame(width:120,height:50)
                                .foregroundStyle(activeTab == tab ? Color.accentColor : Color.white.opacity(0))
                        }

                    }
                    
                }
                .background{
                    RoundedRectangle(cornerRadius: 70)
                        .frame(width:260,height:60)
                        .foregroundStyle(Color.white.opacity(0.1))
                }
        
                Spacer()
                Button {
                    
                } label: {
                    Image(systemName:"plus")
                        .font(.system(size: 30))
                        .foregroundColor(.white)
                        .padding(15)
                        .background(
                            Circle()
                                .fill(Color.accentColor)
                        )
                    
                }
                .foregroundStyle(Color.white)
                
                
            }.padding(.horizontal)
        }
        .padding(.vertical,-8)
        .padding(.trailing,20)
        .padding(.leading,30)
    }
}


#Preview {
    ContentView()
        .environmentObject(BlogViewModel())
        .preferredColorScheme(.dark)
}

