//
//  DropDownMenuView.swift
//  PetCie
//
//  Created by apprenant110 on 14/12/2026.
//

import SwiftUI

struct DropdownMenuView: View {
    @Binding var listing: ListingData
    let animalTypes: [String] = ["Chien", "Chat", "Oiseau", "Lapin"] //==> correction pour avoir la liste, sans laquelle For Each ne peut pas fonctionner

    var body: some View {
        Menu {
            ForEach(animalTypes, id: \.self) { option in
                Button(option, action: { listing.petType = option })
            }
            
        } label: {
//          Label(animalTypes[0], systemImage: "chevron.down") ==> ça allait afficher tout le temps que le chien; j'ai mis un ternaire
            Label(listing.petType.isEmpty ? "Choisir" : listing.petType, systemImage: "chevron.down")
            .padding(6)
            .background(Color.white)
            .foregroundStyle(.black)
            .cornerRadius(8)
            .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.separator), lineWidth: 0.5)
            )
          
        }
    }
}

#Preview {
    DropdownMenuView(listing:.constant(generatePosts[0]))
}
