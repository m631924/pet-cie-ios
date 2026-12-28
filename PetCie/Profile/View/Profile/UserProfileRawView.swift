//
//  CussView.swift
//  PetCie
//
//  Created by apprenant115 on 13/12/2026.
//

import SwiftUI

struct UserProfileRawView: View {
    var customer: Customer
    var body: some View {
        HStack{
            Image(systemName: customer.icon)
                .font(.title2)
                .foregroundStyle(.darkGreen)
            Text(customer.name)
                .font(.title2)
                .foregroundStyle(.darkGreen)
            
        }
    }
}

#Preview {
    UserProfileRawView(customer: customers[0])
}
