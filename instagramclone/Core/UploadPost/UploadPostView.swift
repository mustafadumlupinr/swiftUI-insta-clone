//
//  UploadPostView.swift
//  instagramclone
//
//  Created by Mustafa Dumlupınar on 12.09.2025.
//

import SwiftUI
import PhotosUI

struct UploadPostView: View {
    @Binding var tabIndex: Int
    @State private var caption: String = ""
    @State private var imagePickerPresented = false
    @StateObject var viewModel = UploadPostViewModel()
    var body: some View {
        VStack{
            //Action Toolbar
            HStack{
                Button{
                    caption = ""
                    viewModel.selectedImage = nil
                    viewModel.postImage = nil
                    tabIndex = 0
                }label: {
                    Text("Cancel")
                }
                Spacer()
                Button{
                    
                }label: {
                    Text("New Post")
                        .fontWeight(.semibold)
                }
                Spacer()
                Button{
                    
                }label: {
                    Text("Upload")
                        .fontWeight(.semibold)
                }
            }
            .padding(.horizontal)
            
            //Post ve açıklama
            HStack{
                
                if let image = viewModel.postImage {
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(width: 100,height: 100)
                        .clipped()
                }
                TextField("Enter your Caption...",text: $caption,axis: .vertical  )
            }
            .padding(.horizontal)
            
            Spacer()
            
        }
        .onAppear(){
            imagePickerPresented.toggle()
        }
        .photosPicker(isPresented: $imagePickerPresented, selection: $viewModel.selectedImage)
    }
}

#Preview {
    UploadPostView(tabIndex: .constant(0))
}
