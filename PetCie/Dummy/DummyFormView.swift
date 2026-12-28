//
//  DummyFormView.swift
//  PetCie
//
//  Created by apprenant110 on 11/12/2026.
//

import SwiftUI

struct FormulaireView: View {
    private enum Champ: Hashable {
        case prenom, email
    }

    @State private var prenom = ""
    @State private var email = ""
    @FocusState private var champActif: Champ?

    var body: some View {
        Form {
            Section("Identité") {
                TextField("Prénom", text: $prenom)
                    .focused($champActif, equals: .prenom)
                    .submitLabel(.next)
                    .onSubmit { champActif = .email }

                TextField("Email", text: $email)
                    .focused($champActif, equals: .email)
                    .keyboardType(.emailAddress)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .submitLabel(.done)
                    .onSubmit { champActif = nil }
            }

            Section {
                Button("Valider") {
                    champActif = nil
                }
            }
        }
    }
}



////



#Preview {
    FormulaireView()
}
