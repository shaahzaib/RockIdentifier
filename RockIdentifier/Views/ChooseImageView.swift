////
////  ChooseImageView.swift
////  RockIdentifier
////
////  Created by Macbook Pro on 12/09/2025.
////
//
//import SwiftUI
//import PhotosUI
//struct ChooseImageView: View {
//    @Binding var isPresented: Bool
//    @State private var selectedItem:PhotosPickerItem? // hold selected image
//    @State private var selectedImage: UIImage? // hold uploaded image
//    
//    var body: some View {
//        VStack{
//            if let selectedImage = selectedImage{
//                Image(uiImage: selectedImage)
//                    .resizable()
//                    .scaledToFit()
//                    .frame(width: 400, height: 300)
//                    .cornerRadius(25)
//            }else{
//                Text("no photo selected")
//            }
//            
//            uploadPhoto
//        }
//    }
//}
//
//#Preview {
//    ChooseImageView(isPresented: .constant(false))
//}
//
//
//
//extension ChooseImageView{
//    private var uploadPhoto: some View{
//        HStack(spacing: 40) {
//            PhotosPicker(selection: $selectedItem, matching: .images, photoLibrary: .shared()){
//                VStack {
//                    Button(action: {
//                        
//                        isPresented = false
//                    }) {
//                        Image("camera")
//                            .resizable()
//                            .frame(width: 60, height: 60)
//                            .padding()
//                            .background(Color.white)
//                            .cornerRadius(16)
//                            .shadow(radius: 5)
//                    }
//                    Text("Camera")
//                        .foregroundColor(.black)
//                }
//            }
//            
//            
//        }
//    }
//    /*
//     ZStack {
//     Color.black.opacity(0.4)
//     .ignoresSafeArea()
//     .onTapGesture {
//     isPresented = false
//     }
//     
//     VStack(spacing: 20) {
//     HStack {
//     Spacer()
//     Button(action: { isPresented = false }) {
//     Image(systemName: "xmark.circle")
//     .font(.title2)
//     .foregroundColor(.black.opacity(0.7))
//     }
//     .padding(.top)
//     .offset(x: 10)
//     }
//     .padding(.horizontal)
//     
//     Text("CHOOSE IMAGE")
//     .font(.headline)
//     .foregroundColor(.black)
//     
//     
//     
//     VStack {
//     Button(action: {
//     
//     isPresented = false
//     }) {
//     Image("photos")
//     .resizable()
//     .frame(width: 60, height: 60)
//     .padding()
//     .background(Color.white)
//     .cornerRadius(16)
//     .shadow(radius: 5)
//     }
//     Text("Gallery")
//     .foregroundColor(.black)
//     }
//     }
//     Spacer()
//     }
//     .padding()
//     .frame(width: 300, height: 250)
//     .background(Color.white)
//     .cornerRadius(24)
//     .shadow(radius: 10)
//     }
//     */
//}
