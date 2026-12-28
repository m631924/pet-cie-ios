//
//  ListingTypeSelectorView.swift
//  PetCie
//
//  Created by apprenant110 on 11/12/2026.
//

import SwiftUI

struct ListingTypeSelectorView: View {
    @Binding var listingType : String // // adopt, lostFound, petSitting
    // Adoption, "Disparu & Retrouvé", "Pet-Sitting"
    @State var adoptColor : Color = Color.light
    @State var lostFoundColor : Color = Color.lightActive
    @State var petSittingColor : Color = Color.lightActive
    
    var body: some View {
        
        VStack{
            HStack {
                Button {
                    listingType = "Adoption"
                    adoptColor = Color.light
                    lostFoundColor = Color.lightActive
                    petSittingColor = Color.lightActive
                    
                } label: {
                    Text("Adopter")
                        .foregroundStyle( Color.black )
                        //.padding(16)
                        .padding(.vertical, 16)
                        .padding(.horizontal, 6)
                        .background(adoptColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                Spacer()
                Button {
                    listingType = "Disparu & Retrouvé"
                    adoptColor = Color.lightActive
                    lostFoundColor = Color.light
                    petSittingColor = Color.lightActive

                } label: {
                    Text("Disparu & trouvé")
                        .foregroundStyle( Color.black )
                        .padding(.vertical, 16)
                        .padding(.horizontal, 6)
                        .background(lostFoundColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                Spacer()
                Button {
                    listingType = "Pet-sitting"
                    adoptColor = Color.lightActive
                    lostFoundColor = Color.lightActive
                    petSittingColor = Color.light

                } label: {
                    Text("Pet sitting")
                        .foregroundStyle( Color.black )
                        .padding(.vertical, 16)
                        .padding(.horizontal, 6)
                        .background(petSittingColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                

            }
            .padding(8) // color area around all buttons
            .background(Color.lightActive)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(.top, 20)
            .padding(.bottom, 20)
            .padding(.leading, 8)
            .padding(.trailing, 8)
            

        }

    }
}

#Preview {
    ListingTypeSelectorView(listingType: .constant("adopt"))
}
