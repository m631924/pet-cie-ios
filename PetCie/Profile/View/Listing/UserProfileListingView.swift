//
//
//  UserProfileView.swift
//  PetCie
//
//  Created by apprenant115 on 11/12/2026.
//

import SwiftUI

struct UserProfileListingView: View {
    @Binding var annonces: [MyListingData]
    
    var body: some View {
        
        if annonces.isEmpty {
            Text("Vous n'avez aucune annonce.")
                .foregroundStyle(.normalActive)
                .listRowBackground(Color.clear)
        }
        ForEach($annonces) {$annonce in
            if annonce.isDeleted == false {
                MyListingRowView(annonce: $annonce)
                //                        .listRowBackground(Color.lightHover)
            }
            
        }
        .scrollContentBackground(.hidden)
        //            .background(.lightHover)
        .navigationTitle("Mes annonces")
        .toolbarVisibility(.hidden, for: .tabBar)
    }
    
}

#Preview {
    NavigationStack {
        UserProfileListingView(annonces: .constant(mesAnnonces))
    }
}
