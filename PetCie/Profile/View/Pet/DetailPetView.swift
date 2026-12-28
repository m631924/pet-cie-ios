//
//  DetailPetView.swift
//  PetCie
//
//  Created by apprenant115 on 14/12/2026.
//

import SwiftUI

struct DetailPetView: View {
    var pet: PetData
    
    var body: some View {
        ScrollView {
            
            VStack(spacing: 40){
                Spacer()
                Text(pet.name)
                    .font(.largeTitle)
                    .bold()
                    .foregroundStyle(.darkGreen)
                    .padding(24)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .glassEffect(.regular, in: .rect(cornerRadius: 30))
                    .background(.clear, in: RoundedRectangle(cornerRadius: 30))
                    .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
                Image(pet.photo)
                    .resizable()
                    .scaledToFill()
                    .frame(width: 320, height: 320)
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .glassEffect(.regular, in: .rect(cornerRadius: 30))
                    .background(.white, in: RoundedRectangle(cornerRadius: 30))
                    .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
                
                VStack(alignment: .leading){
                    HStack{
                        Text("Race:")
                            .font(.body)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        Text(pet.race)
                            .font(.body)
                            .fontWeight(.regular)
                            .foregroundStyle(.darkGreen)
                    }
                    HStack{
                        Text("Carnet de santé:")
                            .font(.body)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        Text(pet.health)
                            .font(.body)
                            //.lineLimit(1)
                            .foregroundStyle(.darkGreen)
                    }
                    HStack{
                        Text("ID (optionnel):")
                            .font(.body)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        Text(pet.identification)
                            .font(.headline)
                            .fontWeight(.regular)
                            .foregroundStyle(.darkGreen)
                    }
                    
                    HStack{
                        Text("Ville:")
                            .font(.body)
                            .bold()
                            .foregroundStyle(.darkGreen)
                        Text(pet.localisation)
                            .font(.body)
                            .fontWeight(.regular)
                            .foregroundStyle(.darkGreen)
                        Spacer()
                    }
                }
                .padding(24)
                .frame(maxWidth: .infinity, alignment: .leading)
                .glassEffect(.regular, in: .rect(cornerRadius: 30))
                .background(.clear, in: RoundedRectangle(cornerRadius: 30))
                .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
                
                Spacer()
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .navigationTitle("Mes animaux")
//            .frame(maxWidth: .infinity)
//            .background(.lightHover)
            .navigationBarTitleDisplayMode(.inline)
        }
        .frame(maxWidth: .infinity)
        .background(.lightHover)
        .toolbarVisibility(.hidden, for: .tabBar)
    }
}

#Preview {
    DetailPetView(pet: pets[0])
}
