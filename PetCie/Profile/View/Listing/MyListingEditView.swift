//
//  MyListingEditView.swift
//  PetCie
//
//  Created by apprenant115 on 14/12/2026.
//

import SwiftUI

struct MyListingEditView: View {
    @Binding var annonce: MyListingData
    @Environment(\.dismiss) var dismiss // ==> permet de fermer la feuille
    let animalTypes: [String] = ["Chien", "Chat", "Oiseau", "Lapin"]
    
    
    var body: some View {
        NavigationStack {  //==>> nécessaire car il y aura une nouvelle fenêtre
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Modifier")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.darkGreen)
                        .frame(maxWidth: .infinity)
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Titre:")
                            .font(.title3)
                        TextField("Un adorable compagnon poilu cherche sa nouvelle famille", text: $annonce.title)
                            .padding(12)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                    }
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Description:")
                            .font(.title3)
                        TextEditor(text: $annonce.description)
                            .frame(height: 150)
                            .padding(12)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Ville:")
                            .font(.title3)
                        TextField("Lyon", text: $annonce.city)
                            .padding(12)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                    }
                    
                    HStack {
                        Text("Type d'animal:")
                            .font(.title3)
                        Spacer()
                        Picker("Type d'animal", selection: $annonce.animalType) {
                            ForEach(animalTypes, id: \.self) { type in
                                Text(type)
                            }
                        }
                        .tint(.darkGreen)
                    }
                    
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Prix:")
                            .font(.title3)
                        HStack{
                            TextField("0", value: $annonce.price, format:
                                    .number)
                            .keyboardType(.numberPad)
                            .padding(12)
                            .background(.white, in: RoundedRectangle(cornerRadius: 8))
                                .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray.opacity(0.3)))
                            Text("€")
                                .font(.title3)
                        }
                    }
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Photo :")
                            .font(.title3)
                        if annonce.photo.isEmpty {
                            RoundedRectangle(cornerRadius: 14, style: .continuous)
                                .fill(Color.gray.opacity(0.2))
                                .frame(width: 120, height: 120)
                                .overlay(
                                    Image(systemName: "photo")
                                        .font(.title)
                                        .foregroundStyle(.gray)
                                )
                        } else {
                            Image(annonce.photo)
                                .resizable()
                                .scaledToFit()
                                .frame(width: 120, height: 120)
                                .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        }
                    }
                    Button {
                        dismiss()
                    } label: {
                        Text("Sauvegarder les modifications")
                            .bold()
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.darkGreen, in: RoundedRectangle(cornerRadius: 20))
                    }
                }
                
                .padding()
            }
            .scrollDismissesKeyboard(.immediately)
            .background(.lightHover)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Fermer") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    MyListingEditView(annonce: .constant(mesAnnonces[0]))
}
