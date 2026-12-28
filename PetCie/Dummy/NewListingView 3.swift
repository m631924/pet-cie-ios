//
//  NewListingView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct NewListingView3: View {
    @State var listingType : String = "adopt"
    @State var adoptColor : Color = Color.light
    @State var lostFoundColor : Color = Color.lightActive
    @State var petSittingColor : Color = Color.lightActive
    
    var body: some View {
        
        VStack{
            HStack {
                Button {
                    listingType = "adopt"
                    adoptColor = Color.light
                    lostFoundColor = Color.lightActive
                    petSittingColor = Color.lightActive
                    
                } label: {
                    Text("Adopter")
                        .foregroundStyle( Color.black )
                        .padding(20)
                        .background(adoptColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                Spacer()
                Button {
                    listingType = "lostFound"
                    adoptColor = Color.lightActive
                    lostFoundColor = Color.light
                    petSittingColor = Color.lightActive

                } label: {
                    Text("Disparu/trouvé")
                        .foregroundStyle( Color.black )
                        .padding(20)
                        .background(lostFoundColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                Spacer()
                Button {
                    listingType = "petSitting"
                    adoptColor = Color.lightActive
                    lostFoundColor = Color.lightActive
                    petSittingColor = Color.light

                } label: {
                    Text("Pet sitting")
                        .foregroundStyle( Color.black )
                        .padding(20)
                        .background(petSittingColor)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                
                

            }
            .padding(10)
            .background(Color.lightActive)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .padding(EdgeInsets(top: 20, leading: 8, bottom: 20, trailing: 8))
            
            Spacer()
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.lightHover)

    }
    
}

#Preview {
    NewListingView3(listingType: "Adopt")
}
