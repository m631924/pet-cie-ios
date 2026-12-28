//
//  DetailUserProfilView.swift
//  PetCie
//
//  Created by apprenant115 on 13/12/2026.
//

import SwiftUI

struct DetailUserProfileView: View {
    var customer: Customer
    
    var body: some View {
        VStack{
            Spacer()
            HStack{
                Image(systemName: customer.icon)
                    .font(.largeTitle)
                    .foregroundStyle(.darkGreen)
                Text(customer.name)
                    .font(.largeTitle)
                    .foregroundStyle(.darkGreen)
            }
            
            .padding()
            .glassEffect(.regular, in: .rect(cornerRadius: 60))
            .background(.white, in: Capsule())
            .shadow(color: .black.opacity(0.15), radius: 20, y: 10)
            Spacer()
        }
        .frame(maxWidth: .infinity)
        .background(.lightHover)
        .navigationBarTitleDisplayMode(.inline)
        .toolbarVisibility(.hidden, for: .tabBar)
        
    }
}

#Preview {
    DetailUserProfileView(customer: customers[0])
}
