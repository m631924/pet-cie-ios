//
//  UserProfileView.swift
//  PetCie
//
//  Created by apprenant115 on 11/12/2026.
//

import SwiftUI

struct UserProfileView: View {
    @State var currentUser: UserData = userDetails[0]
    @State var annonces: [MyListingData] = mesAnnonces
    
    var body: some View {
        VStack{
            
        
        NavigationStack{
            List{
                ForEach(customers) {customer in
                    NavigationLink{
                        destination(for: customer)
                    } label: {
                        UserProfileRawView(customer: customer)
                        
                    }
                }
            }
            
            .scrollContentBackground(.hidden)
            .background(.lightHover)
            .navigationTitle("Votre compte")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarBackground(.lightHover, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
            
    }
        
    }
    
    @ViewBuilder
    func destination(for customer: Customer) -> some View {
        switch customer.name {
        case "Profil":
            UserProfileInfoView(user: currentUser)
        case "Mes animaux":
            DetailPetView(pet: pets[0])
        case "Mes annonces":
            UserProfileListingView(annonces: $annonces)
        case "Réglages":
            UserProfileSettingView(user: $currentUser, annonces: $annonces)
        default:
            DetailUserProfileView(customer: customer)
        }
        
    }
}

#Preview {
    UserProfileView()
}
