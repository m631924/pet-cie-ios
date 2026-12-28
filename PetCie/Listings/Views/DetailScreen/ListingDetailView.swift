//
//  ListingDetailView.swift
//  PetCie
//
//  Created by apprenant101 on 11/12/2026.
////
//
//
//

import SwiftUI

struct ListingDetailView: View {
    let detail: ListingData
    var authorProfile:  UserData  {
        return getProfile(author: detail.author)
    }
    
    var isPetsitting: Bool
    var isMissingAndFind: Bool
    
    var body: some View {
        // Ceci est la vu en détail quand on clique sur l'image ou le text
        VStack {
            // PETSITTING ----------------------------------------------
            if isPetsitting == true {
                ScrollView {
                    VStack (spacing: 8) {
                        // Le nom de la catégorie avec le titre du poste
                        HStack {
                            Image(authorProfile.userPhoto)
                                .resizable()
                                .clipShape(Circle())
                                .frame(width: 50, height: 50)
                            
                            VStack {
                                Text(detail.category)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.normalActive)
                                Text(detail.title)
                                    .foregroundStyle(.darkGreen)
                                    .fontWeight(.bold)
                                    .font(.headline)
                            }
                        }
                        
                        // le bouton ainsi que l'image
                        ButtonFavoriteOnImageView(detail: detail)
                        
                        
                        // La description du post dans un clipShade
                        VStack(alignment: .leading, spacing: 8) {
                            
                            
                            HStack {
                                Text("Age : \(detail.age) ans")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            HStack {
                                Text("Exp : \(detail.experience)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            Text(detail.description)
                                .font(.subheadline)
                            HStack {
                                Text("Publié par \(detail.author) \(detail.date)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            HStack {
                                Text("\(detail.city)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                                
                            }
                            HStack {
                                Text("\(detail.price.formatted())")
                                Text("€ L'heure")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                        }
                    }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 18)
            } else if isMissingAndFind == true {
                // DISPARU ET TROUVER -----------------------------------------
                    ScrollView {
                        VStack (spacing: 8) {
                            // Le nom de la catégorie avec le titre du poste
                            HStack {
                                Image(authorProfile.userPhoto)
                                    .resizable()
                                    .clipShape(Circle())
                                    .frame(width: 50, height: 50)
                                
                                VStack {
                                    Text(detail.category)
                                        .font(.title)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.normalActive)
                                    Text(detail.title)
                                        .foregroundStyle(.darkGreen)
                                        .fontWeight(.bold)
                                        .font(.headline)
                                }
                            }
                            
                            // le bouton ainsi que l'image
                            ButtonFavoriteOnImageView(detail: detail)
                            
                            
                            // La description du post dans un clipShade
                            VStack(alignment: .leading, spacing: 8) {
                                Text(detail.description)
                                    .font(.subheadline)
                                HStack {
                                    Text("Publié par \(detail.author) \(detail.date)")
                                        .font(.body)
                                        .foregroundStyle(.darkGreen)
                                }
                                HStack {
                                    Text("\(detail.city)")
                                        .font(.body)
                                        .foregroundStyle(.darkGreen)
                                    
                                }
                                HStack {
                                    Text("\(detail.price.formatted())")
                                    Text("€ L'heure")
                                        .font(.body)
                                        .foregroundStyle(.darkGreen)
                                }
                            }
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.bottom, 18)
            } else {
                // ADOPTION ----------------------------------------------
                ScrollView {
                    VStack (spacing: 8) {
                        // Le nom de la catégorie avec le titre du poste
                        HStack {
                            Image(authorProfile.userPhoto)
                                .resizable()
                                .clipShape(Circle())
                                .frame(width: 50, height: 50)
                            
                            VStack {
                                Text(detail.category)
                                    .font(.title)
                                    .fontWeight(.bold)
                                    .foregroundStyle(.normalActive)
                                Text(detail.title)
                                    .foregroundStyle(.darkGreen)
                                    .fontWeight(.bold)
                                    .font(.headline)
                            }
                        }
                        
                        // le bouton ainsi que l'image
                        ButtonFavoriteOnImageView(detail: detail)
                        
                        
                        // La description du post dans un clipShade
                        VStack(alignment: .leading, spacing: 8) {
                            
                            HStack {
                                Text("Age : \(detail.agePet)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            HStack {
                                Text("Santé : \(detail.healthPet)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            
                                Text(detail.description)
                                    .font(.subheadline)
                            
                            
                            
                            HStack {
                                Text("Publié par \(detail.author) \(detail.date)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                            }
                            HStack {
                                Text("à \(detail.city)")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                                
                            }
                            HStack {
                                Text("\(detail.price.formatted())")
                                Text("€")
                                    .font(.body)
                                    .foregroundStyle(.darkGreen)
                                
                            }
                        }
                        
                        
                        
                    }
                }
                .padding(.horizontal, 12)
                .padding(.bottom, 18)
            }
            
            // le bouton qui envoie à la page du profile de l'utilisateur du post
            NavigationLink {
                ContactAuthorView(item: detail)
            } label: {
                Text("Contacter")
                    .font(.title2)
                    .foregroundStyle(.light)
                    .fontWeight(.bold)
                    .padding(12)
                    .padding(.leading, 22)
                    .padding(.trailing, 22)
                    .background(.normalActive)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                
            }
        }
        .background(.lightHover)
        
    }
}


#Preview {
    ListingDetailView(detail: generatePosts[0], isPetsitting: false, isMissingAndFind: false)
}
