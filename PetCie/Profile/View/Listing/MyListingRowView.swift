//
//  MyListingRowView.swift
//  PetCie
//
//  Created by apprenant115 on 14/12/2026.
//

import SwiftUI

struct MyListingRowView: View {
    @Binding var annonce: MyListingData
    @State var showEdit: Bool = false
    
    var body: some View {
        HStack(spacing: 12) {
            NavigationLink {
                MyListingDetailView(annonce: annonce)
            } label: {
                HStack(spacing: 12) {
                    Image(annonce.photo)
                        .resizable()
                        .scaledToFill()
                        .frame(width: 90, height: 90)
                        .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .padding(.horizontal)
                    
                    VStack(alignment: .leading, spacing: 4) {
                        Text(annonce.title)
                            .font(.callout)
                            .bold()
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                            .foregroundStyle(.darkGreen)
                        Text("\(annonce.price, specifier: "%.f") €")
                            .font(.subheadline)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        
                        Text("\(annonce.city) · \(annonce.date)")
                            .font(.caption)
                            .foregroundStyle(.gray)
                        Text(annonce.isPaused ? "En pause" : "En ligne")
                            .font(.caption)
                            .bold()
                            .foregroundStyle(.white)
                            .padding(.horizontal, 4)
                            .padding(.vertical, 2)
                            .background(annonce.isPaused ? Color.normalActive : Color.darkGreen, in: Capsule())
                    }
                    Spacer()
                }
            }
            
            Menu {
                if annonce.isPaused {
                    Button {
                        annonce.isPaused = false
                    } label: {
                        Label("Réactiver", systemImage: "play.circle")
                    }
                } else {
                    Button {
                        showEdit = true
                    } label: {
                        Label("Modifier", systemImage: "pencil")
                    }
                    
                    Button {
                        annonce.isPaused = true
                    } label: {
                        Label("Mettre en pause", systemImage: "pause.circle")
                    }
                }
                
                Button(role: .destructive) {
                    annonce.isDeleted = true
                } label: {
                    Label("Supprimer", systemImage: "trash")
                }
            } label: {
                Image(systemName: "ellipsis")
                    .rotationEffect(.degrees(90)) // on tourne les 3 points pour les mettre à la verticale
                    .font(.title3)
                    .foregroundStyle(.darkGreen)
                    .frame(width: 44, height: 44)
            }
            .menuOrder(.fixed)
        }
        .padding(.vertical, 4)
        .sheet(isPresented: $showEdit) {
            MyListingEditView(annonce: $annonce)
        }
    }
}

#Preview {
    NavigationStack {
        MyListingRowView(annonce: .constant(mesAnnonces[0]))
    }
}
