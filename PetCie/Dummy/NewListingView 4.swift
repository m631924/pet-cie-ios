//
//  NewListingView.swift
//  PetCie
//
//  Created by apprenant110 on 10/12/2026.
//

import SwiftUI

struct NewListingView4: View {
    @State var listingType : String = "adopt"
    @State var adoptColor : Color = Color.light
    @State var LostFoundColor : Color = Color.light
    
    var body: some View {
        
        VStack{
            HStack {
                Button {
                    listingType = "adopt"
                } label: {
                    Text("Adopter")
                        .foregroundStyle( Color.black )
                        .padding(20)
                        .background(Color.light)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 20)
                        )
                }
                Spacer()
                Button {
                    listingType = "lostFound"
                } label: {
                    Text("Disparu/trouvé")
                }
                Spacer()
                Button {
                    listingType = "petSitting"
                } label: {
                    Text("Pet sitting")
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
        //Spacer()
        //Text("Hello, World!")
    }
    
}




//                draftListings.append(ListingData(author: "Me", category: listingType, title: "", description: "", date: "", city: "", petType: ""))
//                print("Draft modified")
//                print(draftListings[0])
//                print(draftListings[1])


#Preview {
    NewListingView4(listingType: "Adopt")
}
