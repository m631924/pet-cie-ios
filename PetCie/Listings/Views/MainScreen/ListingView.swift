//
//  ListingView.swift
//  PetCie
//
//  Created by apprenant101 on 10/12/2026.
//

import SwiftUI

struct ListingView: View {
    
    var body: some View {
        NavigationStack {
            ScrollView {
                
                
                //            NOTE pour FERNANDO: ICI La bar de recherche, je pense qu'il faut créé une view comme ca pour chaque page ou on doit l'utiliser c'est fait (je crois que Sophie s'en ai charger donc a verifier dans sa partie ou lui demander)
                
                
                
                VStack {
                    
                    // Le titre annonces avec son icone
                    HStack {
                        Image(systemName: "list.bullet.clipboard.fill")
                            .foregroundStyle(.normalActive)
                            .font(.title3)
                            .fontWeight(.bold)
                        Text("Annonces")
                            .foregroundStyle(.normalActive)
                            .font(.title)
                            .fontWeight(.bold)
                        Spacer()
                    }
                    .padding(16)
                    Spacer()
                    
                    
                    
                    // ADOPTION ------------------------------
                    // Nouvel écran (écran enfant) quand tu appuie sur la catégorie jusqu'à la flèche
                    NavigationLink {
                        ListingScrollView(isPetsitting: false, isMissingAndFind: false)
                    }label: {
                        CategoryNameView(name: "Adoption")
                    }
                    
                    // ScrollView Horizontal pour les ListingCell de la catégory Adoption
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach (generatePosts.reversed().filter { $0.category == "Adoption" }) { post in
                                ListingCellView(item: post, isPetsitting: false, isMissingAndFind: false)
                            }
                        }
                    }
                    .padding(.bottom, 16)
                    
                    // DDISPARU & RETROUVER ------------------------------
                    // Nouvel écran (écran enfant) quand tu appuie sur la catégorie jusqu'à la flèche
                    NavigationLink {
                        ListingScrollView(isPetsitting: false, isMissingAndFind: true)
                    }label: {
                        CategoryNameView(name: "Disparu & Retrouvé")
                    }
                    
                    // ScrollView Horizontal pour les ListingCell de la catégory Missing&Find
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach (generatePosts.reversed().filter { $0.category == "Disparu & Retrouvé" }) { post in
                                ListingCellView(item: post, isPetsitting: false, isMissingAndFind: true)
                            }
                        }
                    }
                    .padding(.bottom, 16)
                    
                    // PETSITTING ------------------------------
                    // Nouvel écran (écran enfant) quand tu appuie sur la catégorie jusqu'à la flèche
                    NavigationLink {
                        ListingScrollView(isPetsitting: true, isMissingAndFind: false)
                    }label: {
                        CategoryNameView(name: "Pet-sitting")
                    }
                    
                    // ScrollView Horizontal pour les ListingCell de la catégory Petsitting
                    ScrollView(.horizontal, showsIndicators: false) {
                        
                        HStack {
                            ForEach (generatePosts.reversed().filter { $0.category == "Pet-sitting" }) { post in
                                ListingCellView(item: post, isPetsitting: true, isMissingAndFind: false)
                            }
                        }
                    }
                    .padding(.bottom, 16)
                }
            }
            .padding(.leading, 8)
            .background(.lightHover)
        }
    }
}


#Preview {
    ListingView()
}
