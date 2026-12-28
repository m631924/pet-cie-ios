//
//  ListingControl.swift
//  PetCie
//
//  Created by apprenant110 on 14/12/2026.
//
import PhotosUI
import SwiftUI
import Foundation

//CRUD: create, read, update, delete

func createDraftListing(listing:ListingData) {
    print("sauvegarde de brouillon")
}

func deleteDraftListing(listing:ListingData) {
    print("suppresion du brouillon")
}

func publishListing(listing: Binding<ListingData>, selectedItem: Binding<PhotosPickerItem?>, selectedImage: Binding<UIImage?>) {
    print("publication de l'annonce")
    //@EnvironmentObject var listingVM: ListingViewModel
    // add new post to all posts
    generatePosts.append(listing.wrappedValue)
    //listingVM.addListing(newListing)
    // delete form values (reset form)
    resetForm(listing:listing, selectedItem:selectedItem,selectedImage:selectedImage)
    
}

func resetForm(listing:Binding<ListingData>, selectedItem: Binding<PhotosPickerItem?>, selectedImage: Binding<UIImage?>){
    listing.wrappedValue.author = ""
    listing.wrappedValue.category = ""
    listing.wrappedValue.image = ""
    listing.wrappedValue.imageData = nil
    listing.wrappedValue.title = ""
    listing.wrappedValue.description = ""
    listing.wrappedValue.date = ""
    listing.wrappedValue.city = ""
    listing.wrappedValue.price = 0
    listing.wrappedValue.isFavorite = false
    listing.wrappedValue.price = 0
    selectedItem.wrappedValue = nil
    selectedImage.wrappedValue = nil
 
    
}

func cancelPublishListing(listing:Binding<ListingData>, selectedItem: Binding<PhotosPickerItem?>, selectedImage: Binding<UIImage?>) {
    print("annuler publication d'annonce")
    resetForm(listing:listing, selectedItem:selectedItem,selectedImage:selectedImage)}


func updateListing(listing:Binding<ListingData>) {
    print("modification de l'annonce")
}


func deleteListing(listing:Binding<ListingData>)  {
    print("suppression de l'annonce")
}

