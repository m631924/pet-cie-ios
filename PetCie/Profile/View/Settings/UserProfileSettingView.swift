//
//
//  UserProfileView.swift
//  PetCie
//
//  Created by apprenant115 on 11/12/2026.
//

import SwiftUI

struct UserProfileSettingView: View {
    @Binding var user: UserData
    @Binding var annonces: [MyListingData]
    @State var showDeletedAlert: Bool = false //==>> on met false si on veut voir l'alerte de confirmation de suppression d'annonce quand on appuie sur supprimer
    @State var accountDeleted: Bool = false // ==>> on met true si le compte a été supprimé
    
    var body: some View {
        List {
            Section("Mon compte") {
                NavigationLink {
                    EditEmailView(user: $user)
                } label: {
                    HStack {
                        Image(systemName: "envelope")
                            .foregroundStyle(.darkGreen)
                        VStack(alignment: .leading) {
                            Text("Modifier adresse mail:")
                                .font(.callout)
                                .foregroundStyle(.normalActive)
                            Text(user.email)
                                .foregroundStyle(.darkGreen)
                        }
                    }
                }
                
                NavigationLink {
                    EditAddressView(user: $user)
                } label: {
                    HStack {
                        Image(systemName: "house")
                            .foregroundStyle(.darkGreen)
                        VStack(alignment: .leading) {
                            Text("Changer mon adresse:")
                                .font(.callout)
                                .foregroundStyle(.normalActive)
                            Text(user.street)
                                .foregroundStyle(.darkGreen)
                            Text("\(user.postalCode) \(user.city)")
                                .foregroundStyle(.darkGreen)
                        }
                    }
                }
                
            }
            
            Section {
                if accountDeleted {
                    Text("Votre compte a bien été supprimé")
                        .foregroundStyle(.gray)
                } else {
                    Button(role: .destructive) {
                        showDeletedAlert = true
                    } label: {
                        Label("Supprimer mon compte", systemImage: "trash")
                    }
                }
            } footer: {
                Text("La supression de votre compte entrainera la suppression automatique de vos annonces")
            }
        }
        .scrollContentBackground(.hidden)
        .background(.lightHover)
        .navigationTitle("Réglages")
        .alert("Supprimer votre compte ?", isPresented: $showDeletedAlert) {
            Button("Annuler", role: .cancel) {}
            Button("Supprimer", role: .destructive) {
                accountDeleted = true
                annonces.removeAll()
            }
        } message: {
            Text("Vos annonces seront supprimées également")
        }
        
    }
    
}

#Preview {
    NavigationStack {
            UserProfileSettingView(user: .constant(userDetails[0]), annonces: .constant(mesAnnonces))
        }
    
}
