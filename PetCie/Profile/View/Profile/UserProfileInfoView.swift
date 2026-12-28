//
//  UserProfileInfoView.swift
//  PetCie
//
//  Created by apprenant115 on 15/12/2026.
//

import SwiftUI

struct UserProfileInfoView: View {
    var user: UserData
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()

            Text(user.userName)
                .font(.largeTitle)
                .bold()
                .foregroundStyle(.darkGreen)
// si pas de photo, icône à la place ==> voir si on garde comme ça
            if user.userPhoto.isEmpty {
                RoundedRectangle(cornerRadius: 44, style: .continuous)
                    .fill(.white)
                    .frame(width: 200, height: 200)
                    .overlay(
                        Image(systemName: user.userIcon)
                            .font(.system(size: 80))
                            .foregroundStyle(.darkGreen)
                    )
            } else {
                Image(user.userPhoto)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 200, height: 200)
                    .clipShape(RoundedRectangle(cornerRadius: 30, style: .continuous))
                    .glassEffect(.regular, in: .rect(cornerRadius: 30))
                    .background(.white, in: RoundedRectangle(cornerRadius: 30))
                    .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
            }
            VStack(alignment: .leading, spacing: 20) {
                
                HStack(alignment: .top) {
                    Image(systemName: user.adressIcon)
                        .font(.headline)
                    VStack(alignment: .leading) {
                        Text("Adresse :")
                            .font(.title3)
                            .bold()
                        Text(user.street)
                        Text("\(user.postalCode) \(user.city)")
                    }
                }
                
                HStack(alignment: .top) {
                    Image(systemName: "envelope")
                        .font(.headline)
                    VStack(alignment: .leading) {
                        Text("Email :")
                            .font(.title3)
                            .bold()
                        Text(user.email)
                    }
                }
            }
            .foregroundStyle(.darkGreen)
            .padding(24)
            .frame(maxWidth: .infinity, alignment: .leading)
            .glassEffect(.regular, in: .rect(cornerRadius: 30))
            .background(.white, in: RoundedRectangle(cornerRadius: 30))
            .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
            .padding(.horizontal)

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(.lightHover)
        .navigationTitle("Mon profil")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.hidden, for: .tabBar)
    }
}

#Preview {
    NavigationStack {
        UserProfileInfoView(user: userDetails[0])
    }
}
