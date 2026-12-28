//
//  DummyView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//
import PhotosUI
import SwiftUI

struct PhotoPickerExample: View {
    @State private var selectedItem2: PhotosPickerItem?
    @State private var selectedImage: Image?
    
    @State var selectedItems: [PhotosPickerItem] = []

    var body: some View {
        VStack(spacing: 20) {
            selectedImage?
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 300)

            PhotosPicker(
                "Choisir une photo",
                selection: $selectedItem2,
                matching: .images
            )
            .buttonStyle(.borderedProminent)
            
            
//            PhotosPicker(selection: $selectedItems,
//                                 matching: .images) {
//                        Image(systemName: "house")
//                        //Text("Select Multiple Photos")
//                    }
            
        }
        .onChange(of: selectedItem2) { _, newItem in
            Task {
                if let data = try? await newItem?.loadTransferable(type: Data.self),
                   let uiImage = UIImage(data: data) {
                    selectedImage = Image(uiImage: uiImage)
                }
            }
        }
    }
}
#Preview {
    PhotoPickerExample()
}
