//
//  EditEmailView.swift
//  PetCie
//
//  Created by apprenant115 on 15/12/2026.
//

import SwiftUI

struct EditEmailView: View {
    @Binding var user: UserData
    @Environment(\.dismiss) var dismiss // ==>> nous permet de revenir au précédent écran
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Modifier mon adresse mail")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.darkGreen)
                    .frame(maxWidth: .infinity)
                
                VStack(alignment: .leading, spacing: 12) {
                    Text("Adresse mail :")
                        .font(.title3)
                    TextField("prenom.nom@exemple.com", text: $user.email)
                    //clavier avec le signe @:
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding(12)
                        .background(.white, in: RoundedRectangle(cornerRadius: 8))
                        .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                    if user.email.contains("@") == false {  //pour vérifier que l'user met bien un @
                        Text("L'adresse mail doit contenir un @")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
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
                .disabled(user.email.contains("@") == false)   // bouton bloqué tant qu'il n'y a pas de @ ==> à voir si on garde
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
        }
        .scrollDismissesKeyboard(.immediately)
        .background(.lightHover)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    NavigationStack {
        EditEmailView(user: .constant(userDetails[0]))
    }
}
