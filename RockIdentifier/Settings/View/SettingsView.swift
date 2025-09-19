//
//  SettingsView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 08/09/2025.
//

import SwiftUI

struct SettingsView: View {
    @StateObject var settingsVm = SettingsViewModel()
    var body: some View {
        NavigationView {
            VStack {
                
                
                Spacer()
                upgradeBtn
                
                List {
                    ForEach(settingsVm.settingSections) { section in
                        Button {
                            if let url = URL(string: "https://play.google.com/store") {
                                UIApplication.shared.open(url)
                            }
                        }
                        label: {
                            SettingsRowView(section: section)
                        }
                        .foregroundStyle(.white)
                        .listRowInsets(.init(top: 5, leading: 0, bottom: 5, trailing: 0))
                        
                    }
                }
                .listStyle(.insetGrouped)
                .scrollContentBackground(.hidden)
                
            }
            .padding(.horizontal,-10)
            .padding(.vertical)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .principal) {
                    Text("Settings")
                        .font(.system(size: 22, weight: .semibold))
                }
            }
        }
    }
}

#Preview {
    SettingsView()
        .preferredColorScheme(.dark)
}

extension SettingsView{
    
    //MARK: Upgrade Button
    private var upgradeBtn:some View{
        Button(action: {
            
        }, label: {
            HStack{
                Circle()
                    .frame(width: 40,height: 40)
                    .foregroundStyle(.white)
                Spacer()
                VStack(alignment: .leading) {
                    Text("Upgrade to Pro")
                        .font(.system(size: 20))
                        .bold()
                    
                    Text("Get access of all premium features")
                }
                Spacer()
            }
        })
        .frame(height: 60)
        .padding()
        .padding(.leading)
        .foregroundStyle(.white)
        .background(
            LinearGradient(
                colors: [
                    Color(red: 1.0, green: 0.66, blue: 0.0),   // #FFA800
                    Color(red: 0.8, green: 0.30, blue: 0.0)    // #FF4D00
                ],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
        .cornerRadius(30)
        .padding(.horizontal,20)
        .padding(.top,20)
    }
}
