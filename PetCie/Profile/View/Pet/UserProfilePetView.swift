//
//
//  UserProfileView.swift
//  PetCie
//
//  Created by apprenant115 on 11/12/2026.
//

import SwiftUI

struct UserProfilePetView: View {
    var body: some View {
        List{
            ForEach(pets) { pet in
                NavigationLink {
                    DetailPetView(pet: pet)
                } label: {
                    HStack{
                        Text(pet.name)
                            .font(.largeTitle)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        Image(pet.photo)
                            .resizable()
                            .scaledToFill()
                            .frame(width: 190, height: 190)
                            .clipShape(Circle())
                        
                    }
                    
                }
            }
            .navigationTitle("Mes animaux")
            .toolbarVisibility(.hidden, for: .tabBar)
            
        }
        
    }
    
}

#Preview {
    NavigationStack {
        UserProfilePetView()
    }
}
