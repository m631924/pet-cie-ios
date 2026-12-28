//
//  ListingControl.swift
//  PetCie
//
//  Created by apprenant101 on 15/12/2026.
//

//userIcon: "",
//userName: "Thomas Garnier",
//userPhoto: "thomasGarnier",
//street: "5 Place Kléber",
//postalCode: "67000",
//city: "Strasbourg",
//email: "thomas.garnier@exemple.com"

import Foundation

func getProfile(author: String) -> UserData {
    
    let isFound : Bool = false
    // search in existing users
    for userProfile in userDetails {
        if userProfile.userName == author {
            return userProfile
        }
    }
    
    if !isFound {
        print("user not found")
        return UserData(userIcon: "Non", userName: author, userPhoto: "NON", street: "PAS rue", postalCode: "00000", city: "NOON", email: "No")
    }
    
    
}

//func convertImage(isData: Bool){
//    var item: ListingData
//    if isData == true {
//        item.image
//    } else {
//        item.imageData
//    }
//}


