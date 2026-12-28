//
//  ButtonCancelPublishView.swift
//  PetCie
//
//  Created by apprenant110 on 14/12/2026.
//
import PhotosUI
import SwiftUI

struct ButtonCancelPublishView: View {
    @Binding var listing:ListingData
    @Binding var selectedItem: PhotosPickerItem?
    @Binding var selectedImage: UIImage?
    var body: some View {
        HStack{
            Spacer()
            Button {
                cancelPublishListing(listing:$listing, selectedItem: $selectedItem,selectedImage: $selectedImage)
            } label: {
                Text("Annuler")
                    .foregroundStyle(Color.light)
                    .fontWeight(.bold)
                    .frame(width: 96)
                    .padding(16)
                    .background(Color.normalRed)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
            }
            
            
            Button {
                publishListing(listing: $listing, selectedItem: $selectedItem,selectedImage: $selectedImage)
                
            } label: {
                Text("Publier")
                    .foregroundStyle(Color.light)
                    .frame(width: 96)
                    .fontWeight(.bold)
                    .padding(16)
                    .background(Color.normalActive)
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                
            }
            Spacer()
        }
        .padding(.top,16 ) // around Cancel and Publish buttons
    }
}

#Preview {
    ButtonCancelPublishView(listing:.constant(generatePosts[0]), selectedItem: .constant(nil), selectedImage: .constant(nil))
}
