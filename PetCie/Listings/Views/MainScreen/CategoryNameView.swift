//
//  CategoryNameView.swift
//  PetCie
//
//  Created by apprenant101 on 10/12/2026.
//

import SwiftUI

struct CategoryNameView: View {
    var name: String
    
    var body: some View {
        
        
        HStack {
            Text(name)
                .foregroundStyle(.darkGreen)
                .font(.title3)
                .fontWeight(.semibold)
            Spacer()
            Text("voir plus")
                .foregroundStyle(.darkGreen.opacity(0.5))
                .font(.footnote)
                .fontWeight(.semibold)
        }
        .padding(.horizontal, 16)
        
    }
}


#Preview {
    CategoryNameView(name: "Adoptionfyjrjuykut")
}
