//
//  ListingScrollView.swift
//  PetCie
//
//  Created by apprenant101 on 11/12/2026.
//

import SwiftUI

struct ListingScrollView: View {
    // J'ai crée une grille qui permet d'afficher les élément en ligne de 2 sur une colone de 2 pour qu'il se suivent
    let gridListingCell: [GridItem] = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var isPetsitting: Bool
    var isMissingAndFind: Bool
    
    var body: some View {
        ScrollView {
            VStack {
                if isPetsitting == true {
                    Text("Pet-sitting")
                        .foregroundStyle(.normalActive)
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    LazyVGrid(columns: gridListingCell) {
                        ForEach (generatePosts.filter { $0.category == "Pet-sitting" }) { post in
                            ListingCellForCatalogView(item: post, isPetsitting: true, isMissingAndFind: false)
                        }
                    }
                  
                } else if isMissingAndFind ==  true {
                    Text("Disparu & Retrouvé")
                        .foregroundStyle(.normalActive)
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    LazyVGrid(columns: gridListingCell) {
                        ForEach (generatePosts.filter { $0.category == "Disparu & Retrouvé" }) { post in
                            ListingCellForCatalogView(item: post, isPetsitting: false, isMissingAndFind: true)
                        }
                    }
                
                  
                } else {
                    Text("Adoption")
                        .foregroundStyle(.normalActive)
                        .font(.title)
                        .fontWeight(.semibold)
                    
                    // Ici je précise de faire une grille en vertical pour mon tableau de grille gridListingCell que je réutilise pour les autre ListingScrollView
                    LazyVGrid(columns: gridListingCell) {
                        ForEach (generatePosts.filter { $0.category == "Adoption" }) { post in
                            ListingCellForCatalogView(item: post, isPetsitting: false, isMissingAndFind: false)
                        }
                    }
                }
            }
        }
        .background(.lightHover)
    }
}

#Preview {
    ListingScrollView(isPetsitting: true, isMissingAndFind: false)
}
