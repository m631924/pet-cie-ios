//
//  EditAdressView.swift
//  PetCie
//
//  Created by apprenant115 on 15/12/2026.
//

import SwiftUI

struct EditAddressView: View {
    @Binding var user: UserData
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {

                Text("Changer mon adresse")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.darkGreen)
                    .frame(maxWidth: .infinity)

                VStack(alignment: .leading, spacing: 12) {
                    Text("Numéro et rue:")
                        .font(.title3)
                    TextField("12 rue des Lilas", text: $user.street)
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("Code postal:")
                        .font(.title3)
                    TextField("69003", text: $user.postalCode)
                    //clavier avec uniquement des chiffres :
                        .keyboardType(.numberPad)
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                }
                VStack(alignment: .leading, spacing: 12) {
                    Text("Ville:")
                        .font(.title3)
                    TextField("Lyon", text: $user.city)
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                }

                Button {
                    dismiss()
                } label: {
                    Text("Enregistrer")
                        .bold()
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.darkGreen, in: RoundedRectangle(cornerRadius: 20))
                }
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 16)
        }
        
        .scrollDismissesKeyboard(.immediately)
        .background(.lightHover)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        EditAddressView(user: .constant(userDetails[0]))
    }
}
