//
//  ContentView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 04/09/2025.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var vm:BlogViewModel
    @State private var activeTab : TabModel = .home
    @State private var isTabbarHidden : Bool = false
 
    var body: some View {
     
            ZStack(alignment: .bottom) {
                
                Group {
                    if #available(iOS 18, *){
                        TabView(selection:$activeTab) {
                            Tab.init(value: .home) {
                                HomeView()
                                    .environmentObject(vm)
                                    .toolbarVisibility(.hidden, for: .tabBar)
                                
                            }
                            Tab.init(value: .history) {
                                HistoryView()
                                    .environmentObject(vm)
                                    .toolbarVisibility(.hidden, for: .tabBar)
                            }
                            Tab.init(value: .settings) {
                                SettingsView()
                                    .environmentObject(vm)
                                    .toolbarVisibility(.hidden, for: .tabBar)
                            }
                        }
                    }else{
                        TabView(selection: $activeTab) {
                            HomeView()
                                .environmentObject(vm)
                                .tag(TabModel.home)
                            
                            HistoryView()
                                .environmentObject(vm)
                                .tag(TabModel.history)
                            
                            SettingsView()
                                .environmentObject(vm)
                                .tag(TabModel.settings)
                        }
                        .background{
                            if !isTabbarHidden{
                                HideTabBar{
                                    print("hidden")
                                    isTabbarHidden = true
                                }
                            }
                        }
                    }
                }
                
                if(!vm.isChildView) {
                    FooterView(activeTab: $activeTab)
                        .background(Color.black)
                }
            }
            .onAppear {
                DispatchQueue.main.async {
                    vm.isChildView = false
                }
            }
        }
    }


#Preview {
    ContentView()
        .environmentObject(BlogViewModel())
        .environmentObject(Router())
        .preferredColorScheme(.dark)
       
        
}

struct HideTabBar: UIViewRepresentable{
    var result: () -> ()
    func makeUIView(context: Context) -> some UIView {
        let view = UIView(frame: .zero)
        view.backgroundColor = .clear
        DispatchQueue.main.async{
            if let tabController = view.tabController{
                tabController.tabBar.isHidden = true
                result()
            }
        }
        return view
        }
    func updateUIView(_ uiView: UIViewType, context: Context) {
        
    }
    
    
}

extension UIView{
    var tabController : UITabBarController? {
        if let controler = sequence(first: self, next: {
            $0.next
        }).first(where: { $0 is UITabBarController }) as? UITabBarController {
            return controler
        }
        return nil
    }
}
