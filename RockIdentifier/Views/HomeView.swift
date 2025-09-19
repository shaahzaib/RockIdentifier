//
//  HomeView.swift
//  RockIdentifier
//
//  Created by Macbook Pro on 04/09/2025.
//

import SwiftUI

struct HomeView: View {
    @State var searchText : String = ""
    @State var identify: Bool = false
    @EnvironmentObject var vm : BlogViewModel
    
    var body: some View {
        NavigationView{
            ZStack {
                VStack(spacing: 4){
                    HomePageTitle
                    
                    SearchBarView(searchText: $searchText)
                        .offset(y: -10)
                    RockIdentificationSection
                    
                    ExploreRockSection
                    
                    ExploreBlogsSection
                    
                    Spacer()
                    //HomePageFooter
                    
                }
                .padding(.vertical,10)
                .padding(.horizontal,5)
                .onAppear {
                    vm.isChildView = false
                }
            }
        }
    }
}

#Preview {
    HomeView()
        .environmentObject(BlogViewModel())
        .preferredColorScheme(.dark)
}



extension HomeView{
    
    //MARK: HomePageTitle
    private var HomePageTitle: some View{
        HStack{
            VStack(alignment: .leading){
                
                Text("Snap, ") +
                Text(" Identify")
                    .foregroundColor(Color.accentColor)
                
                Text("& Learn")
            }
            .font(.system(size: 30))
            .bold()
            Spacer()
        }
        .padding(.leading)
        .offset(y: -20)
    }
    
    //MARK: RockIdentificationSection
    private var RockIdentificationSection: some View{
        ZStack{
            Rectangle()
                .foregroundStyle(Color.white.opacity(0.1))
                .frame(width: 390,height: 280)
                .cornerRadius(20)
            
            VStack(spacing: 5){
                
                Rockimage
                Text("What's This Rock?")
                    .font(.title2.bold())
                Text("Snap a Photo and Discover It's Details")
                IdentifyBtn
                
            }
            .offset(y: -25)
        }.padding(.top,10)
        
    }
    
    //MARK: RockImage
    private var Rockimage: some View{
        ZStack{
            Circle().fill(Color.white.opacity(0.05))
                .frame(width: 130)
                .clipShape(Circle())
            
            Image("hRock")
                .resizable()
                .scaledToFill()
                .frame(width: 160,height: 160)
            
            Image("rockFrame")
                .resizable()
                .frame(width: 170, height: 160)
        }
    }
    
    //MARK: IdentifyBtn
    private var IdentifyBtn: some View{
        NavigationLink{
            MaterialAnalysisView()
                .onAppear {
                    vm.isChildView = true
                }
        } label: {
            HStack{
                Spacer()
                Text("Identify Now")
                Spacer()
                Image(systemName: "arrow.right")
                Spacer()
            }
            .foregroundStyle(.white)
            .font(.system(size: 20))
            .frame(width:180,height: 40)
            .background(
                LinearGradient(
                    gradient: Gradient(stops: [
                        .init(color: Color(red: 0.0, green: 208/255, blue: 201/255), location: 0.0761),
                        .init(color: Color(red: 0.0, green: 128/255, blue: 128/255), location: 0.8793)
                    ]),
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            
            .clipShape(Capsule())
            .padding()
        }
    }
    
    
    //MARK: Explore Rocks
    private var ExploreRockSection: some View{
        HStack{
            Text("Explore Rocks")
                .font(.system(size: 18))
                .fontWeight(.semibold)
            
            Spacer()
            
            NavigationLink {
                BlogsPageView()
                    .onAppear {
                        vm.isChildView = true
                    }
            } label: {
                HStack {
                    Text("View All")
                    Image(systemName: "arrow.right")
                }
                .font(.system(size: 15))
                .foregroundStyle(Color.accentColor)
                
            }
        }
    }
    
    
    //MARK: Explore Blogs
    private var ExploreBlogsSection: some View{
        ScrollView(.horizontal,showsIndicators: false){
            HStack {
                ForEach(vm.blogs){blog in
                    NavigationLink {
                        BlogDetailsView(blog: blog)
                            .environmentObject(vm)
                    } label: {
                        BlogView(blog: blog)
                    }
                    .foregroundStyle(Color.white)
                    .fontWeight(.semibold)
                }
            }
        }
    }
}
