//
//  ListingFormView.swift
//  PetCie
//
//  Created by apprenant110 on 11/12/2026.
//
import PhotosUI
import SwiftUI

// chaque annonce a:
//var author: String -- à recuperer
//var category: String -- à recuperer
//var image: String = "" //j'ai rajouter ceci !
//var title: String --ok
//var description: String --ok
//var date : String -- à recuperer
//var city: String -- ok
//var price: Double = 0.0 --ok
//var isFavorite: Bool = false -- ok valeur par défaut
//var petType: String

struct ListingFormView: View {
    @Binding var newListing : ListingData
    @Binding var listingType : String // // Adoption, Disparu & Retrouvé, Pet-sitting
    var stringPrice : String = ""
    // Update listing type
    
    @State var selectedItem: PhotosPickerItem?
    @State var selectedImage: UIImage?
    
    
    @State var numberFormatter: NumberFormatter = {
        var numberFormatter = NumberFormatter()
        numberFormatter.numberStyle = .decimal
        return numberFormatter
    }()

    var titlePlaceHolder : String {
        if listingType == "Adoption"{
            return titlePlaceHolders[0]
        } else if listingType == "Disparu & Retrouvé"{
            return titlePlaceHolders[1]
        } else if listingType == "Pet-sitting"{
            return titlePlaceHolders[2]
        } else {
            // Warning, case not identified
            print("Case not identified\n" + #fileID)
            return "titlePlaceHolders[0]"
        }
    }
    var descriptionPlaceHolder : String{
        if listingType == "Adoption"{
            return descriptionPlaceHolders[0]
        } else if listingType == "Disparu & Retrouvé"{
            return descriptionPlaceHolders[1]
        } else if listingType == "Pet-sitting"{
            return descriptionPlaceHolders[2]
        } else {
            // Warning, case not identified
            print("Case not identified\n" + #fileID)
            return descriptionPlaceHolders[0]
        }
            
    }
    
 
    
    
    var body: some View {
        
        ScrollView{
            
            VStack(alignment: .leading, spacing: 30){
                
                VStack(alignment: .leading, spacing: 4){
                    Text("Titre :")
                    TextField(titlePlaceHolder, text: $newListing.title, axis: .vertical)
                        .lineLimit(2, reservesSpace: true)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 10)
                        .background(Color(.systemBackground))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    
                }
                
                
                VStack(alignment: .leading, spacing: 4){
                    Text("Description :")
                    TextField(descriptionPlaceHolder, text: $newListing.description, axis: .vertical)
                        .lineLimit(6, reservesSpace: true)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 10)
                        .background(Color(.systemBackground))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    
                }
                
                
                VStack(alignment: .leading, spacing: 4){
                    Text("Ville :")
                    TextField("Lyon", text: $newListing.city)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 10)
                        .background(Color(.systemBackground))
                        .cornerRadius(8)
                        .overlay(
                            RoundedRectangle(cornerRadius: 8)
                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                        )
                    
                }
                
                
                VStack(alignment: .leading, spacing: 4){
                    Text("Type d'animal :")
                    DropdownMenuView(listing: $newListing)
                    
                    
                    
                }
                
                if listingType == "Adoption" || listingType == "Pet-sitting" {
                    VStack(alignment: .leading, spacing: 4){
                        Text("Prix :")
                        HStack{
                            TextField("0.00", value: $newListing.price, formatter : numberFormatter)
                                .keyboardType(.decimalPad)
                                .padding(.vertical, 12)
                                .padding(.horizontal, 10)
                                .background(Color(.systemBackground))
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                                )

                            Text(listingType == "Adoption" ? "€" : "€/heure")
                        }
                        if listingType == "Pet-sitting"{
                            Text("€")
                        }
                    }
                }
                
                //---
                
                
                VStack {
                    PhotosPicker(
                        selection: $selectedItem,
                        matching: .images
                    ) {
                        if let selectedImage {
                            Image(uiImage: selectedImage)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .frame(height: 200)
                                .clipShape(RoundedRectangle(cornerRadius: 10))
                        } else {
                            VStack(spacing: 10) {
                                Image(systemName: "photo.badge.plus")
                                    .font(.system(size: 35))
                                    .foregroundStyle(.black)

                                Text("Ajouter une photo")
                                    .foregroundStyle(.black)
                            }
                            .frame(maxWidth: .infinity)
                            .frame(height: 150)
                            .background(Color.gray.opacity(0.1))
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                        }
                    }
                    .onChange(of: selectedItem) { newItem in
                        Task {
                            guard let newItem else {
                                selectedImage = nil
                                newListing.imageData = nil
                                return
                            }

                            guard let data = try? await newItem.loadTransferable(type: Data.self),
                                  let image = UIImage(data: data) else {
                                return
                            }

                            selectedImage = image
                            newListing.imageData = data
                        }
                    }
                }

                
                // ---
                
                ButtonCancelPublishView(listing: $newListing, selectedItem:$selectedItem, selectedImage:$selectedImage)

                
            }
            .padding()
            
            
        }
        .scrollDismissesKeyboard(.immediately)
    }
}

#Preview {
    //ListingFormView(newListing: .constant(generatePosts[0]))
    ListingFormView(
        newListing: .constant(draftListings[0]),
        listingType: .constant("Adoption"))
//    ListingFormView(
//        newListing: .constant(draftListings[0]),
//        listingType: .constant("Disparu & Retrouvé"))
//    ListingFormView(
//        newListing: .constant(draftListings[0]),
//        listingType: .constant("Pet-sitting"))
}
