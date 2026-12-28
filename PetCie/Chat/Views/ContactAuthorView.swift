//
//  EnterWithContactView.swift
//  PetCie
//
//  Created by apprenant101 on 15/12/2026.
//
//userIcon: "",
//userName: "Thomas Garnier",
//userPhoto: "thomasGarnier",
//street: "5 Place Kléber",
//postalCode: "67000",
//city: "Strasbourg",
//email: "thomas.garnier@exemple.com"

import SwiftUI

struct ContactAuthorView: View {
    let item: ListingData
    var authorProfile:  UserData  {
        return getProfile(author: item.author)
    }
    
    var body: some View {
        //        MessagesData(author: "Moi", authorImage: "Mathis", chat: ChatData(conversation: ["test"]), lastMessage: "last", lastMessageDate: "18H", isRead: false)
        VStack {
            HStack {
                Image(authorProfile.userPhoto)
                    .resizable()
                    .clipShape(Circle())
                    .frame(width: 90, height: 90)
                    .padding(.trailing, 12)
                Text(authorProfile.userName)
                    .font(.title3)
                    .bold()
                    .foregroundStyle(.darkGreen)
                Spacer()
            }
            .padding(22)
            .background(.normal)
            
            
            
            VStack (alignment: .leading, spacing: 6) {
                Text("Ville : \(authorProfile.city)")
                    .font(.body)
                    .foregroundStyle(.darkGreen)
                    
                Text("Rue : \(authorProfile.street)")
                    .font(.body)
                    .foregroundStyle(.darkGreen)
                   
                Text("Postal : \(authorProfile.postalCode)")
                    .font(.body)
                    .foregroundStyle(.darkGreen)
                  
                Text("Email : \(authorProfile.email)")
                    .font(.body)
                    .foregroundStyle(.darkGreen)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(12)
            
//            Spacer()
            
            HStack {
                NavigationLink {
                    MessageWithAuthorView(item: item)
                } label:  {
                    Text("Envoyer un message")
                        .font(.title3)
                        .foregroundStyle(.light)
                        .fontWeight(.bold)
                        .padding(12)
                        .background(.normalActive)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(24)
                Spacer()
                
            }
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(.lightHover)
        
        
    }
}

#Preview {
    ContactAuthorView(item: generatePosts[0])
}
