//
//  MyListinngDetailView.swift
//  PetCie
//
//  Created by apprenant115 on 15/12/2026.
//

import SwiftUI

struct MyListingDetailView: View {
    var annonce: MyListingData
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                
                if annonce.photo.isEmpty {
                    RoundedRectangle(cornerRadius: 30, style: .continuous)
                        .fill(Color.gray.opacity(0.2))
                        .overlay (
                            Image(systemName: "photo")
                                .font(.system(size: 60))
                                .foregroundStyle(.gray)
                            
                        )
                } else {
                    Color.clear
                        .frame(maxWidth: .infinity)
                        .frame(height: 280)
                        .overlay(
                            Image(annonce.photo)
                                .resizable()
                                .scaledToFill()
                        )
                        .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text(annonce.title)
                        .font(.title)
                        .bold()
                    
                    Text("\(annonce.price, specifier: "%.f") €")
                        .font(.title2)
                        .bold()
                    
                    Text(annonce.isPaused ? "En pause" : "En ligne")
                        .font(.callout)
                        .bold()
                        .foregroundStyle(.white)
                        .padding(.horizontal, 8)
                        .padding(.vertical, 2)
                        .background(annonce.isPaused ? Color.normalActive : Color.darkGreen, in: Capsule())
                    
                    Divider()
                    
                    HStack {
                        Text("Catégorie : ")
                            .bold()
                        Text(annonce.category)
                    }
                    HStack {
                        Text("Type d'animal : ")
                            .bold()
                        Text(annonce.animalType)
                    }
                    HStack {
                        Text("Ville : ")
                            .bold()
                        Text(annonce.city)
                    }
                    HStack {
                        Text("Publiée le : ")
                            .bold()
                        Text(annonce.date)
                    }
                    
                    Divider()
                    
                    Text(annonce.description.isEmpty ? "Ecrivez votre texte ici" : annonce.description)
                }
                .foregroundStyle(.darkGreen)
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(.white, in: RoundedRectangle(cornerRadius: 30))
                .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
        }
        .background(.lightHover)
        .navigationTitle("Mes annonces")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.hidden, for: .tabBar)
    }
    
}

#Preview {
    MyListingDetailView(annonce: mesAnnonces[0])
}
