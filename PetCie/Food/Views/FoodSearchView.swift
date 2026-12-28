//
//  FoodSearchView.swift
//  PetCie
//
//  Created by apprenant115 on 16/12/2026.
//

import SwiftUI

struct FoodSearchView: View {
    @State var searchText: String = ""
    @FocusState var isSearching: Bool // ==> c'est ce qui permet d'avoir le clavier quand on tape le texte sur la barre
    
    var results: [FoodData] {
        if searchText.isEmpty {
            return []   // rien de tapé → pas de résultat
        }
        return foodLists.filter { food in
            food.animalType.localizedCaseInsensitiveContains(searchText)
            || food.name.localizedCaseInsensitiveContains(searchText)
        }
    }
    var body: some View {
// Nous n'allons pas utiliser la fonction de scan de food avec l'appareil photo, cela semble complexe pour le temps restant
        
        NavigationStack {
            VStack(spacing: 0) {
//param pour la SearchBar
                HStack(spacing: 12) {
//la loupe
                    HStack(spacing: 8) {
                        Image(systemName: "magnifyingglass")
                            .foregroundStyle(.darkGreen)

                        TextField("Rechercher", text: $searchText)
                            .textInputAutocapitalization(.never)
                            .autocorrectionDisabled()
                            .focused($isSearching)
// ==> à mettre dans les axes d'amélioration de notre présentation
//                        Image(systemName: "barcode.viewfinder")
//                            .foregroundStyle(.darkGreen)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .glassEffect(.regular, in: Capsule())
                    .shadow(color: .black.opacity(0.08), radius: 8, y: 4)

                    Button {
                        searchText = ""
                        isSearching = false
                    } label: {
                        Image(systemName: "xmark")
                            .font(.title3)
                            .foregroundStyle(.darkGreen)
                            .frame(width: 48, height: 48)
                            .glassEffect(.regular, in: Circle())
                            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
                    }
                }
                .padding(.horizontal, 24)
                .padding(.top, 16)

// ici on met le contenu de la barre
                ScrollView {
                    if searchText.isEmpty {
                        Text("Recherchez de la nourriture pour votre chat, chien, oiseau ou lapin.")
                            .foregroundStyle(.normalActive)
                            .multilineTextAlignment(.center)
                            .padding(.top, 60)
                            .padding(.horizontal, 24)

                    } else if results.isEmpty {
                        Text("Aucun résultat.")
                            .font(.title3)
                            .foregroundStyle(.normalActive)
                            .padding(.top, 60)

                    } else {
                        VStack(spacing: 12) {
                            ForEach(results) { food in
                                NavigationLink {
                                    FoodView(food: food)
                                } label: {
                                    FoodRawView(food: food)
                                        .padding(12)
                                        .background(.white, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                                }
// pour avoir notre palette de couleurs, sinon le bouton reste bleu natif Apple
                                .buttonStyle(.plain)
                            }
                        }
                        .padding(.horizontal, 24)
                        .padding(.top, 24)
                    }
                }
                .scrollDismissesKeyboard(.immediately)
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
            .background(.lightHover)
            .navigationTitle("Nourriture")
            .navigationBarTitleDisplayMode(.inline)
            
//  ce param permet de chercher mais uniquement avec ces mots clé:
//            .searchable(text: $searchText, prompt: "Chat, chien, oiseau, lapin…")
        }
    }
}

#Preview {
    FoodSearchView()
}
